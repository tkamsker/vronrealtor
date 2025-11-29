# VRone Realtor App

A realtor app for the vron.one platform to manage projects and scan rooms.

_This is a placeholder README file. A more detailed one will be created in the final phase of the project._

#  Lidar https://github.com/Barba2k2/flutter_roomplan

1.) Gemini AI Howo Vido 
# Howto gemini AI and flutter https://www.youtube.com/watch?v=RZPkE5sllck&t=493s

Translate 
Here's a detailed Markdown summary (design doc) based on the content around 8:13 minutes (timestamp 493s) of the YouTube video "Build multiplatform apps with Gemini CLI" covering how to use Gemini CLI with Flutter for app development:

***

# Gemini CLI + Flutter Multiplatform App Development

## Overview

Gemini CLI is an AI-powered terminal assistant that helps generate and maintain Flutter apps across Android, iOS, Web, and Desktop from a single codebase. It works by interpreting natural language prompts and integrating with Flutter's Dart MCP server for task execution such as hot reload, lint fixing, package management, and testing.

## Key Features

- **Multiplatform Support:** Build Flutter apps targeting Android, iOS, Web, and desktop efficiently.
- **AI-Driven Workflow:** Gemini CLI leverages AI models to interpret user commands and generate code, produce design docs, implementation plans, and validate app functionality iteratively.
- **Integration with Development Tools:** The Flutter extension in Gemini CLI connects to Dart MCP server and supports VS Code integration for hot reload, debugging, and refactoring.
- **Specification-Driven Development:** Users describe app behavior in markdown-like specs; Gemini creates design documents and implementation steps which can be reviewed and refined collaboratively.
- **Real-Time Code Editing:** Gemini can propose code edits automatically; you have control over accepting changes or using YOLO mode for automatic acceptance.
- **Multimodal Inputs:** Screenshots and design mockups can be fed to Gemini CLI to influence UI code generation.

## Development Workflow

1. **Environment Setup:**
   - Install Flutter SDK.
   - Install Xcode (for iOS) and Android Studio (for Android).
   - Install Gemini CLI and Flutter extension.
   - Authenticate Gemini CLI with an API key.

2. **Creating a New Project:**
   - Use the `/create app [description]` command to initialize a Flutter project and create a git repository.
   - Gemini generates a design.md file describing app features based on user prompts.
   - Review and edit the design spec if needed.

3. **Implementation Planning:**
   - Gemini generates an implementation.md outlining step-by-step tasks to build the app.
   - Users can approve or suggest changes before starting coding.

4. **Iterative Code Generation:**
   - Gemini executes the plan in phases, writing code, running lint fixes, and performing testing.
   - It automatically launches the app and can hot reload changes.
   - You can intervene and mark tasks as complete to skip or take over parts manually.

5. **UI Design Customization:**
   - Import design mockups or screenshots.
   - Gemini adapts UI code according to these multimodal inputs.

6. **Finalizing & Committing Changes:**
   - Use the `/commit` command to run validations, run tests, and commit changes to git.
   - Gemini ensures the app passes a checklist of code fixes and tests before finalizing.

7. **VS Code Integration:**
   - Connect Gemini CLI to VS Code for live editing and widget selection.
   - Use Flutter DevTools with Gemini for debugging and refining UI components on the fly.

## Benefits

- Faster app prototyping with AI assistance.
- Consistent Flutter best practices enforced via AI rules.
- Smooth cross-platform deployment with a single codebase.
- Enhanced developer productivity from natural language and AI-driven automation.

***