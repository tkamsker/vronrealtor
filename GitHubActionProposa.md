# Improved Flutter CI/CD Pipeline with TestFlight Builds & Build ID Tracking

Here's the enhanced `.github/workflows/flutter-cicd.yml` with **TestFlight-ready iOS apps for dev/stage** and **build ID embedded in the app**:

```yaml
name: Flutter CI/CD with TestFlight & Semantic Releases

on:
  push:
    branches: [ feature/*, dev, stage, main ]
  pull_request:
    branches: [ dev, stage, main ]
  release:
    types: [ published ]

env:
  APP_NAME: merchants-revised
  FLUTTER_VERSION: '3.24.3'
  BUILD_NUMBER: ${{ github.run_number }}-${{ github.sha_short }}
  BUNDLE_ID: com.vronone.merchants-revised

jobs:
  ## FEATURE BRANCHES: Fast tests only
  test-feature:
    if: startsWith(github.ref, 'refs/heads/feature/')
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
      - uses: actions/cache@v4
        with:
          path: |
            ~/.pub-cache
            .dart_tool/package_config.json
          key: flutter-${{ runner.os }}-${{ hashFiles('**/pubspec.lock') }}
      - name: Install dependencies
        run: flutter pub get
      - name: Analyze & test
        run: |
          flutter analyze
          flutter test --coverage

  ## DEV BRANCH: TestFlight iOS + APK + Build ID embedded
  dev-build:
    if: github.ref == 'refs/heads/dev'
    needs: test-feature
    runs-on: macos-13
    environment: dev
    env:
      BACKEND_URL: ${{ secrets.DEV_BACKEND_URL }}
      MATCH_GIT_BASIC_AUTHORIZATION: ${{ secrets.MATCH_GIT_BASIC_AUTHORIZATION }}
      APP_STORE_CONNECT_KEY_ID: ${{ secrets.APP_STORE_CONNECT_KEY_ID }}
      APP_STORE_CONNECT_ISSUER_ID: ${{ secrets.APP_STORE_CONNECT_ISSUER_ID }}
      APP_STORE_CONNECT_KEY_CONTENT: ${{ secrets.APP_STORE_CONNECT_KEY_CONTENT }}
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
          channel: stable
      - uses: actions/cache@v4
        with:
          path: |
            ~/.pub-cache
            .dart_tool/package_config.json
            ~/Library/Developer/Xcode/DerivedData
          key: flutter-macos-${{ hashFiles('**/pubspec.lock') }}
      
      - name: Install Fastlane & Match
        run: |
          sudo gem install fastlane match
          flutter pub get
      
      - name: Set dev environment & build ID
        run: |
          echo "BACKEND_URL=$BACKEND_URL" > .env
          echo "BUILD_VERSION=$BUILD_NUMBER" >> .env
          echo "BUILD_ID=$GITHUB_SHA" >> .env
          flutter pub run build_runner build --delete-conflicting-outputs
      
      - name: Run tests (dev backend)
        run: |
          flutter analyze
          flutter test --coverage
          flutter test integration_test/ --dart-define=BACKEND_URL=$BACKEND_URL
      
      - name: Build Android APK (dev)
        run: flutter build apk --release --flavor=dev
      
      - name: Build iOS TestFlight (dev)
        run: |
          flutter build ipa \
            --release \
            --flavor=dev \
            --export-options-plist=ios/export/dev_export_options.json \
            --build-number=$BUILD_NUMBER \
            --dart-define=BACKEND_URL=$BACKEND_URL \
            --dart-define=BUILD_VERSION=$BUILD_NUMBER \
            --dart-define=BUILD_ID=$GITHUB_SHA
        env:
          MATCH_GIT_BASIC_AUTHORIZATION: ${{ secrets.MATCH_GIT_BASIC_AUTHORIZATION }}
      
      - name: Upload TestFlight IPA (dev)
        uses: actions/upload-artifact@v4
        with:
          name: dev-testflight-ipa-${{ env.BUILD_NUMBER }}
          path: build/ios/ipa/*.ipa
      
      - name: Upload APK (dev)
        uses: actions/upload-artifact@v4
        with:
          name: dev-apk-${{ env.BUILD_NUMBER }}
          path: build/app/outputs/flutter-apk/app-dev-release.apk
      
      - name: Deploy to TestFlight (dev)
        run: |
          fastlane ios testflight_dev
        env:
          APP_STORE_CONNECT_KEY_ID: ${{ secrets.APP_STORE_CONNECT_KEY_ID }}
          APP_STORE_CONNECT_ISSUER_ID: ${{ secrets.APP_STORE_CONNECT_ISSUER_ID }}
          APP_STORE_CONNECT_KEY_CONTENT: ${{ secrets.APP_STORE_CONNECT_KEY_CONTENT }}
          MATCH_GIT_BASIC_AUTHORIZATION: ${{ secrets.MATCH_GIT_BASIC_AUTHORIZATION }}

  ## STAGE BRANCH: TestFlight iOS + APK + Enhanced testing
  stage-build:
    if: github.ref == 'refs/heads/stage'
    needs: dev-build
    runs-on: macos-13
    environment: stage
    env:
      BACKEND_URL: ${{ secrets.STAGE_BACKEND_URL }}
      MATCH_GIT_BASIC_AUTHORIZATION: ${{ secrets.MATCH_GIT_BASIC_AUTHORIZATION }}
      APP_STORE_CONNECT_KEY_ID: ${{ secrets.APP_STORE_CONNECT_KEY_ID }}
      APP_STORE_CONNECT_ISSUER_ID: ${{ secrets.APP_STORE_CONNECT_ISSUER_ID }}
      APP_STORE_CONNECT_KEY_CONTENT: ${{ secrets.APP_STORE_CONNECT_KEY_CONTENT }}
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
      - uses: actions/cache@v4
        with:
          path: |
            ~/.pub-cache
            .dart_tool/package_config.json
            ~/Library/Developer/Xcode/DerivedData
          key: flutter-macos-stage-${{ hashFiles('**/pubspec.lock') }}
      
      - name: Install dependencies & Fastlane
        run: |
          sudo gem install fastlane match
          flutter pub get
      
      - name: Set stage environment & build ID
        run: |
          echo "BACKEND_URL=$BACKEND_URL" > .env
          echo "BUILD_VERSION=$BUILD_NUMBER" >> .env
          echo "BUILD_ID=$GITHUB_SHA" >> .env
          flutter pub run build_runner build
      
      - name: Full test suite (stage backend)
        run: |
          flutter analyze --fatal-infos
          flutter test --coverage
          flutter test integration_test/ --dart-define=BACKEND_URL=$BACKEND_URL
      
      - name: Build Android APK (stage)
        run: flutter build apk --release --flavor=stage
      
      - name: Build iOS TestFlight (stage)
        run: |
          flutter build ipa \
            --release \
            --flavor=stage \
            --export-options-plist=ios/export/stage_export_options.json \
            --build-number=$BUILD_NUMBER \
            --dart-define=BACKEND_URL=$BACKEND_URL \
            --dart-define=BUILD_VERSION=$BUILD_NUMBER \
            --dart-define=BUILD_ID=$GITHUB_SHA
        env:
          MATCH_GIT_BASIC_AUTHORIZATION: ${{ secrets.MATCH_GIT_BASIC_AUTHORIZATION }}
      
      - name: Upload artifacts
        uses: actions/upload-artifact@v4
        with:
          name: stage-testflight-ipa-${{ env.BUILD_NUMBER }}
          path: |
            build/ios/ipa/*.ipa
            build/app/outputs/flutter-apk/app-stage-release.apk
      
      - name: Deploy to TestFlight (stage)
        run: |
          fastlane ios testflight_stage
        env:
          APP_STORE_CONNECT_KEY_ID: ${{ secrets.APP_STORE_CONNECT_KEY_ID }}
          APP_STORE_CONNECT_ISSUER_ID: ${{ secrets.APP_STORE_CONNECT_ISSUER_ID }}
          APP_STORE_CONNECT_KEY_CONTENT: ${{ secrets.APP_STORE_CONNECT_KEY_CONTENT }}

  ## MAIN BRANCH: Production release with semantic versioning
  production-release:
    if: github.ref == 'refs/heads/main'
    needs: [test-feature, stage-build]
    runs-on: ubuntu-latest
    environment: production
    permissions:
      contents: write
      issues: write
      pull-requests: write
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - name: Setup Node.js & Semantic Release
        uses: actions/setup-node@v4
        with:
          node-version: 20
      - run: npm install -g semantic-release @semantic-release/github @semantic-release/changelog
      - name: Production tests
        env:
          BACKEND_URL: ${{ secrets.PROD_BACKEND_URL }}
        run: |
          echo "BACKEND_URL=$BACKEND_URL" > .env
          flutter pub get
          flutter analyze
          flutter test --coverage
      - name: Run semantic-release
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
        run: npx semantic-release
```

## Key Files to Create

### 1. Build ID Display Widget (`lib/widgets/build_info.dart`)
```dart
import 'package:flutter/material.dart';

class BuildInfoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Build: ${String.fromEnvironment('BUILD_VERSION', defaultValue: 'dev')}'),
        Text('Commit: ${String.fromEnvironment('BUILD_ID', defaultValue: 'unknown')}'),
        Text('Backend: ${String.fromEnvironment('BACKEND_URL', defaultValue: 'dev')}'),
      ],
    );
  }
}
```

### 2. Fastlane Setup (`fastlane/Fastfile`)
```ruby
default_platform(:ios)

platform :ios do
  desc "Deploy dev to TestFlight"
  lane :testflight_dev do
    increment_build_number(build_number: ENV['BUILD_NUMBER'])
    upload_to_testflight(
      skip_submission: true,
      changelog: "Dev build #${ENV['BUILD_NUMBER']} - #{Time.now}",
      groups: ["Dev Testers"]
    )
  end
  
  desc "Deploy stage to TestFlight"
  lane :testflight_stage do
    increment_build_number(build_number: ENV['BUILD_NUMBER'])
    upload_to_testflight(
      skip_submission: true,
      changelog: "Stage build #${ENV['BUILD_NUMBER']} - Ready for QA",
      groups: ["QA Testers", "Dev Testers"]
    )
  end
end
```

### 3. Export Options (`ios/export/dev_export_options.json`)
```json
{
  "method": "app-store",
  "uploadBitcode": false,
  "uploadSymbols": true,
  "compileBitcode": false
}
```

### 4. Flutter Flavors (`pubspec.yaml`)
```yaml
flutter:
  flavors:
    dev:
      app:
        name: "Merchants Dev"
    stage:
      app:
        name: "Merchants Stage"
    production:
      app:
        name: "Merchants"
```

## GitHub Secrets Required

```
# Dev Environment
DEV_BACKEND_URL=https://dev-api.vron.one

# Stage Environment  
STAGE_BACKEND_URL=https://stage-api.vron.one

# Production
PROD_BACKEND_URL=https://api.vron.one

# iOS Certificates & App Store Connect
MATCH_GIT_BASIC_AUTHORIZATION=your_match_token
APP_STORE_CONNECT_KEY_ID=ABC123XYZ
APP_STORE_CONNECT_ISSUER_ID=abc-123-456
APP_STORE_CONNECT_KEY_CONTENT=-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n
```

## TestFlight Deployment Flow

```
feature/* → dev [TestFlight Dev + APK] → stage [TestFlight Stage + APK] → main [Production Release]
                    ↓                           ↓
              Build #123 visible           Build #124 visible
             in app settings              in app settings
              Dev testers only             QA + Dev testers
```

**Benefits:**
- ✅ **TestFlight-ready** iOS builds for dev/stage
- ✅ **Build ID** visible in app (`Settings` screen)
- ✅ **Unique build numbers** (`run_number-sha_short`)
- ✅ **Environment-specific** backends & flavors
- ✅ **Fastlane automation** for TestFlight uploads
- ✅ **Artifact storage** for manual testing[1][2]

Testers get notified immediately via TestFlight with exact build numbers visible in the app! 🚀

[1](https://vibe-studio.ai/insights/automating-flutter-ci-cd-pipelines-with-github-actions-and-fastlane)
[2](https://www.linkedin.com/pulse/complete-cicd-guide-flutter-apps-using-codemagic-github-ferreira-l4kuf)