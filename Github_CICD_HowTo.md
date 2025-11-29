# Flutter CI/CD Pipeline for GitHub Actions with Semantic Releases & Multi-Environment Deployments

Create `.github/workflows/flutter-cicd.yml`:

```yaml
name: Flutter CI/CD with Semantic Releases

on:
  push:
    branches: [ feature/*, dev, stage, main ]
  pull_request:
    branches: [ dev, stage, main ]
  release:
    types: [ published ]

env:
  APP_NAME: merchants-revised
  FLUTTER_VERSION: '3.24.3'  # Pin your Flutter version

jobs:
  ## FEATURE BRANCHES: Basic tests only (fast feedback)
  test-feature:
    if: startsWith(github.ref, 'refs/heads/feature/')
    runs-on: ubuntu-latest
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
            .packages
          key: flutter-${{ runner.os }}-${{ hashFiles('**/pubspec.lock') }}
      - name: Install dependencies
        run: flutter pub get
      - name: Analyze code
        run: flutter analyze
      - name: Run unit & widget tests
        run: flutter test --coverage

  ## DEV BRANCH: Full tests + dev backend
  test-dev:
    if: github.ref == 'refs/heads/dev'
    needs: test-feature  # Only if feature tests passed
    runs-on: ubuntu-latest
    environment: dev
    env:
      BACKEND_URL: ${{ secrets.DEV_BACKEND_URL }}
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
      - name: Install deps
        run: flutter pub get
      - name: Set dev environment
        run: |
          echo "BACKEND_URL=$BACKEND_URL" > .env
          flutter pub run build_runner build
      - name: Analyze
        run: flutter analyze
      - name: Run tests (dev backend)
        run: flutter test --coverage
      - name: Integration tests
        run: flutter test integration_test/

  ## STAGE BRANCH: Full tests + stage backend + APK build
  build-stage:
    if: github.ref == 'refs/heads/stage'
    needs: test-dev
    runs-on: ubuntu-latest
    environment: stage
    permissions:
      contents: write  # For semantic-release
    env:
      BACKEND_URL: ${{ secrets.STAGE_BACKEND_URL }}
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0  # Semantic release needs full history
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
      - uses: actions/cache@v4
        with:
          path: |
            ~/.pub-cache
            .dart_tool/package_config.json
            .gradle/caches
          key: flutter-${{ runner.os }}-${{ hashFiles('**/pubspec.lock') }}
      - name: Install deps
        run: flutter pub get
      - name: Set stage env
        run: |
          echo "BACKEND_URL=$BACKEND_URL" > .env
      - name: Analyze & test
        run: |
          flutter analyze
          flutter test --coverage
      - name: Build APK (stage)
        run: flutter build apk --release --flavor=stage
      - name: Upload APK artifact
        uses: actions/upload-artifact@v4
        with:
          name: stage-apk
          path: build/app/outputs/flutter-apk/app-stage-release.apk

  ## MAIN BRANCH: Production tests + semantic release + deploy
  semantic-release:
    if: github.ref == 'refs/heads/main'
    needs: [test-feature, test-dev, build-stage]
    runs-on: ubuntu-latest
    environment: production
    permissions:
      contents: write
      issues: write
      pull-requests: write
    env:
      BACKEND_URL: ${{ secrets.PROD_BACKEND_URL }}
      GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: 20
          cache: 'npm'
      - name: Install semantic-release
        run: npm install -g semantic-release @semantic-release/github @semantic-release/changelog @semantic-release/git
      - name: Set prod env & test
        env:
          BACKEND_URL: ${{ secrets.PROD_BACKEND_URL }}
        run: |
          echo "BACKEND_URL=$BACKEND_URL" > .env
          flutter pub get
          flutter analyze
          flutter test --coverage
      - name: Run semantic-release
        run: npx semantic-release

  ## iOS Builds (requires macOS runner - use self-hosted or Codemagic)
  ios-build:
    if: github.ref == 'refs/heads/main'
    runs-on: macos-13
    environment: production
    needs: semantic-release
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: ${{ env.FLUTTER_VERSION }}
          channel: stable
      - run: flutter pub get
      - run: flutter build ipa --release --flavor=production
        env:
          MATCH_GIT_BASIC_AUTHORIZATION: ${{ secrets.MATCH_GIT_BASIC_AUTHORIZATION }}
          BUILD_NUMBER: ${{ github.run_number }}
      - name: Upload iOS IPA
        uses: actions/upload-artifact@v4
        with:
          name: production-ipa
          path: build/ios/ipa/*.ipa
```

## GitHub Environments & Secrets Setup

**Repository Settings → Environments:**
```
dev:    DEV_BACKEND_URL
stage:  STAGE_BACKEND_URL  
production: PROD_BACKEND_URL, MATCH_GIT_BASIC_AUTHORIZATION (for iOS)
```

**Repository Secrets:**
```
DEV_BACKEND_URL=https://dev-api.yourapp.com
STAGE_BACKEND_URL=https://stage-api.yourapp.com  
PROD_BACKEND_URL=https://api.yourapp.com
MATCH_GIT_BASIC_AUTHORIZATION=your_fastlane_match_token
```

## Branch Protection Rules (Settings → Branches)

```
dev:     Require PR, 1 approval, require status checks [test-dev]
stage:   Require PR from dev, 2 approvals, [build-stage]
main:    Require PR from stage, 2 approvals, [semantic-release]
```

## Flutter Environment Setup

Create `lib/env.dart` (use `flutter_config` or similar):
```dart
const String backendUrl = String.fromEnvironment('BACKEND_URL', defaultValue: 'https://dev-api.yourapp.com');
```

**pubspec.yaml:**
```yaml
dev_dependencies:
  flutter_config: ^2.3.7  # Environment variables
  integration_test: ^2.0.0
```

## Semantic Release Config (package.json)
```json
{
  "release": {
    "branches": ["main"],
    "tagFormat": "v${version}-${env.BRANCH_ENV}",
    "plugins": [
      "@semantic-release/commit-analyzer",
      "@semantic-release/release-notes-generator", 
      "@semantic-release/changelog",
      "@semantic-release/github"
    ]
  }
}
```

## Development Process Summary

```
feature/my-feature ──PR──> dev ──[test-dev CI]──> stage ──[build-stage CI]──> main ──[semantic-release + prod tests]──> Deploy
                           │                    │
                    dev backend            stage backend
```

This transforms your GitLab pipeline to GitHub Actions with Flutter-specific optimizations, semantic versioning, and multi-environment backend testing exactly as requested.[1][3]
