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