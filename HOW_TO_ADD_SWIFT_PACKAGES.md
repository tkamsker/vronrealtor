# HOW_TO_ADD_SWIFT_PACKAGES.md

This document guides you on how to add Swift Package Manager (SPM) dependencies to your Flutter iOS project. This is necessary for integrating native iOS libraries like `NavMeshBuilder`.

## Steps to Add a Swift Package

1.  **Open your iOS project in Xcode:**
    *   Navigate to your Flutter project directory in the terminal.
    *   Run `open ios/Runner.xcworkspace` (or `ios/Runner.xcodeproj` if `.xcworkspace` doesn't exist, though `.xcworkspace` is preferred for projects using CocoaPods).

2.  **Add the Package Dependency:**
    *   In Xcode, with your project open, go to `File > Add Packages...`.
    *   In the search bar that appears, enter the URL of the Swift Package you want to add. For `NavMeshBuilder`, use: `https://github.com/vonture/NavMeshBuilder.git`
    *   Choose the dependency rule (e.g., "Up to Next Major Version").
    *   Click "Add Package".

3.  **Select Target:**
    *   After adding, you'll be prompted to select which targets should use the new package. Ensure `Runner` (your main application target) is selected.
    *   Click "Add Package".

4.  **Verify Integration:**
    *   The package will be downloaded and integrated. You should see it listed under "Package Dependencies" in your project navigator.
    *   Clean your build folder (`Product > Clean Build Folder`) and then build your project (`Product > Build`) to ensure everything compiles correctly.

## For NavMeshBuilder

You will add the `NavMeshBuilder` package using the URL `https://github.com/vonture/NavMeshBuilder.git`.

After successfully adding the package, you can proceed with implementing the native Swift code that utilizes this library.
