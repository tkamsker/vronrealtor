# How to Run This App on Your Mobile Device

This guide explains how to build and run the `vrone_realtor` app on your own physical mobile device (Android or iOS) for testing.

## Prerequisites

1.  **Flutter SDK:** Ensure you have the Flutter SDK installed on your computer. If not, follow the official [Flutter installation guide](https://docs.flutter.dev/get-started/install).
2.  **Git:** Ensure you have Git installed.
3.  **Code Editor:** A code editor like Visual Studio Code with the Flutter extension is recommended.
4.  **Device Setup:**
    *   **For iOS:** You will need a Mac with Xcode installed. You must also set up your physical iOS device for development by following the guide to [run an app on an iOS device](https://docs.flutter.dev/testing/build-modes#ios-setup).
    *   **For Android:** You will need to enable [Developer options and USB debugging](https://developer.android.com/studio/debug/dev-options) on your device.

## Step-by-Step Instructions

### 1. Get the Source Code

Since we are working on your local machine, the source code is already available in the `vrone_realtor` directory. In a real-world scenario, you would clone the project's Git repository:

```bash
# Example:
# git clone <repository_url>
```

### 2. Connect Your Device

Connect your iOS or Android device to your computer with a USB cable.

- **For iOS:** You may need to select "Trust this computer" on your device.
- **For Android:** Ensure "USB debugging" is enabled in the Developer options.

### 3. Verify Device Connection

Open your terminal or command prompt and run the following command to ensure Flutter recognizes your connected device:

```bash
flutter devices
```

You should see your device listed in the output.

### 4. Navigate to the Project Directory

In your terminal, navigate into the project's root folder:

```bash
cd path/to/vrone_realtor
```

### 5. Install Dependencies

Run the following command to fetch all the necessary packages for the project:

```bash
flutter pub get
```

### 6. Run the App

Finally, run the app on your device using this command:

```bash
flutter run
```

Flutter will build the app, install it on your connected device, and launch it. You can now test the app directly on your phone. Any changes you make to the code will be applied instantly with hot reload.


  launch_app (dart MCP Server) {"target":"lib/main.dart","device":"00008140-0005185602DB001C","root":"/Users/thomaskamsker/Documents/Atom/vron.one/playground/vrone_realtor"}         

  # update 
  open -a Simulator

thomaskamsker@MacBook-Pro vrone_realtor % flutter devices

Found 3 connected devices:
  iPhone 16 Pro Max (mobile) • 19EA67E6-6120-45A9-8D83-1A007D0306AA • ios            • com.apple.CoreSimulator.SimRuntime.iOS-18-3 (simulator)
  macOS (desktop)            • macos                                • darwin-arm64   • macOS 14.8.2 23J126 darwin-arm64
  Chrome (web)               • chrome                               • web-javascript • Google Chrome 143.0.7499.147

Found 1 wirelessly connected device:
  Thomas iphone 16 pro max (wireless) (mobile) • 00008140-0005185602DB001C • ios • iOS 18.7.2 22H124

Run "flutter emulators" to list and start any available device emulators.

If you expected another device to be detected, please run "flutter doctor" to diagnose potential issues. You may also try increasing the time to wait for connected devices with the "--device-timeout" flag. Visit https://flutter.dev/setup/ for troubleshooting tips.
thomaskamsker@MacBook-Pro vrone_realtor % flutter run -d ios

No devices found yet. Checking for wireless devices...

No supported devices found with name or id matching 'ios'.

The following devices were found:
Thomas iphone 16 pro max (wireless) (mobile) • 00008140-0005185602DB001C            • ios            • iOS 18.7.2 22H124
iPhone 16 Pro Max (mobile)                   • 19EA67E6-6120-45A9-8D83-1A007D0306AA • ios            • com.apple.CoreSimulator.SimRuntime.iOS-18-3 (simulator)
macOS (desktop)                              • macos                                • darwin-arm64   • macOS 14.8.2 23J126 darwin-arm64
Chrome (web)                                 • chrome                               • web-javascript • Google Chrome 143.0.7499.147
thomaskamsker@MacBook-Pro vrone_realtor % flutter run -d 19EA67E6-6120-45A9-8D83-1A007D0306AA 
Resolving dependencies... 
Downloading packages... 
  characters 1.4.0 (1.4.1 available)
  connectivity_plus 6.1.5 (7.0.0 available)
  flutter_riverpod 2.6.1 (3.0.3 available)
  gql_dedupe_link 2.0.4-alpha+1715521079596 (4.0.0 available)
  hive_ce 2.15.1 (2.16.0 available)
  matcher 0.12.17 (0.12.18 available)
  material_color_utilities 0.11.1 (0.13.0 available)
  normalize 0.9.1 (0.10.0 available)
  riverpod 2.6.1 (3.0.3 available)
  shared_preferences 2.5.3 (2.5.4 available)
  shared_preferences_android 2.4.17 (2.4.18 available)
  test_api 0.7.7 (0.7.8 available)
Got dependencies!
12 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.
Launching lib/main.dart on iPhone 16 Pro Max in debug mode...