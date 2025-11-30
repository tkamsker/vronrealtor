import 'package:flutter/services.dart';
import 'package:logging/logging.dart'; // Import the logging package

final _logger = Logger('ScannerPlatformChannel'); // Create a logger instance

class ScannerPlatformChannel {
  static const MethodChannel _channel = MethodChannel('vron.one/scanner');

  Future<bool> isSupported() async {
    try {
      final bool? isSupported = await _channel.invokeMethod('isSupported');
      return isSupported ?? false;
    } on PlatformException catch (e) {
      _logger.severe(
        "Failed to check if scanner is supported: '${e.message}'.",
        e,
      );
      return false;
    }
  }

  Future<String?> processToGlb(String usdzPath) async {
    try {
      final String? glbPath = await _channel.invokeMethod('processToGlb', {
        'usdzPath': usdzPath,
      });
      return glbPath;
    } on PlatformException catch (e) {
      _logger.severe("Failed to process USDZ to GLB: '${e.message}'.", e);
      return null;
    }
  }

  Future<bool> generateNavmesh(String glbPath) async {
    try {
      final bool? success = await _channel.invokeMethod('generateNavmesh', {
        'glbPath': glbPath,
      });
      return success ?? false;
    } on PlatformException catch (e) {
      _logger.severe("Failed to generate navmesh: '${e.message}'.", e);
      return false;
    }
  }
}
