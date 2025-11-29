# How to Test This Project

This document outlines how to run the automated tests for the `vrone_realtor` application.

## Prerequisites

- You must have the Flutter SDK installed and configured.
- You must be in the root directory of the project (`vrone_realtor`).
- You must have all dependencies installed by running `flutter pub get`.

## Running All Tests

To run all unit and widget tests in the project, use the `run_tests` tool available in Gemini. If you are running tests manually from a terminal, use the following command:

```bash
flutter test
```

This command will discover all files ending in `_test.dart` within the `test/` directory and execute them.

## Viewing Test Coverage

To run the tests and generate a test coverage report, use the following command:

```bash
flutter test --coverage
```

This will create a `coverage/` directory containing a file named `lcov.info`. This file can be used by various tools to visualize the test coverage. For example, if you are using VS Code with an extension like "Coverage Gutters", it can read this file to display coverage information directly in the editor.
