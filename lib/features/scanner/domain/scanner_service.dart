import 'package:flutter_roomplan/flutter_roomplan.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:vrone_realtor/features/scanner/data/scanner_platform_channel.dart';

final _logger = Logger('ScannerService');

class ScannerService {
  final ScannerPlatformChannel _platformChannel;
  final FlutterRoomplan _roomplan = FlutterRoomplan(); // Instantiate here

  ScannerService(this._platformChannel);

  Future<bool> checkLidarSupport() async {
    return await _platformChannel
        .isSupported(); // This check uses my platform channel
  }

  // A method to start RoomPlan scan and get the USDZ path via callback
  Future<void> startRoomPlanScan({
    required Function(String usdzPath) onScanComplete,
    required Function(String error) onError,
  }) async {
    if (!await checkLidarSupport()) {
      _logger.info('LiDAR not supported on this device.');
      onError('LiDAR not supported on this device.');
      return;
    }

    _roomplan.onRoomCaptureFinished(() async {
      try {
        final usdzPath = await _roomplan.getUsdzFilePath();
        if (usdzPath != null) {
          onScanComplete(usdzPath);
        } else {
          onError('USDZ file path not found after scan.');
        }
      } catch (e) {
        onError('Error getting USDZ path: $e');
      }
    });

    try {
      // The startScan method itself is Future<void>
      await _roomplan.startScan();
    } catch (e) {
      _logger.severe('Error starting RoomPlan activity: $e', e);
      onError('Error starting RoomPlan activity: $e');
    }
  }

  // TODO: Add methods for processToGlb and generateNavmesh later, wrapping platform channel
}

final scannerServiceProvider = Provider<ScannerService>((ref) {
  final platformChannel = ref.watch(scannerPlatformChannelProvider);
  return ScannerService(platformChannel);
});

final scannerPlatformChannelProvider = Provider<ScannerPlatformChannel>((ref) {
  return ScannerPlatformChannel();
});
