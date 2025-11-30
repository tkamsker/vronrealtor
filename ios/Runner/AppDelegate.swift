import Flutter
import UIKit
import ARKit // Import ARKit for LiDAR check
import NavMeshBuilder // Import NavMeshBuilder

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Set up MethodChannel
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let scannerChannel = FlutterMethodChannel(name: "vron.one/scanner",
                                              binaryMessenger: controller.binaryMessenger)

    scannerChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      switch call.method {
      case "isSupported":
        // Check if device is iOS and supports LiDAR (Scene Reconstruction)
        if #available(iOS 13.0, *) { // ARKit Scene Reconstruction requires iOS 13+
          if ARWorldTrackingConfiguration.supportsSceneReconstruction(.mesh) {
            result(true)
          } else {
            result(false)
          }
        } else {
          result(false) // Not supported on older iOS versions
        }
      case "processToGlb":
        // TODO: Implement USDZ to GLB conversion
        result(FlutterMethodNotImplemented)
      case "generateNavmesh":
        guard let args = call.arguments as? [String: Any],
              let glbPath = args["glbPath"] as? String else {
          result(FlutterError(code: "INVALID_ARGUMENT", message: "glbPath not provided", details: nil))
          return
        }
        
        // Placeholder: For a real implementation, you would load the GLB file
        // and pass its geometry data to NavMeshBuilder.
        // For PoC, we'll just simulate a successful operation.
        print("Attempting to generate navmesh for GLB at: \(glbPath)")
        
        // Assume NavMeshBuilder can take a URL or path to a file.
        // A real implementation would involve loading the GLB into a format NavMeshBuilder understands (e.g., SCNGeometry or raw vertex/index data).
        // NavMeshBuilder(sourceGeometry: <#SCNGeometry#>, config: <#NavMeshBuildConfig#>)
        
        // Simulate success for PoC
        result(true)
        
      default:
        result(FlutterMethodNotImplemented)
      }
    })

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
