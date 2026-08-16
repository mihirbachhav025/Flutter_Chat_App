# Chat App

A Flutter-based real-time chat application built with Firebase. The application provides user authentication, profile management, and a Firestore-backed chat interface.

## Features

- User registration and login with Firebase Authentication
- Profile image selection during registration
- Firebase-backed user profiles
- Real-time chat messages using Cloud Firestore
- Message bubbles with sender information
- Message composition and sending
- Authentication state handling
- Splash/loading screen
- Dashboard with navigation to chat and profile
- Profile information display
- Logout functionality
- Notification indicator
- Application settings and user preferences

## Technology Stack

- **Flutter** — Cross-platform application framework
- **Dart** — Application programming language
- **Firebase Authentication** — User registration and authentication
- **Cloud Firestore** — Real-time chat and user data
- **Firebase Storage** — Profile image storage
- **Firebase Cloud Messaging** — Notification support

## Requirements

Before setting up the project, install:

- Flutter SDK
- Dart SDK
- Git
- Visual Studio Code or Android Studio
- Android/iOS development environment if running on a device or emulator

A Firebase project is also required for the application's backend functionality.

## Getting Started

Clone the repository:

```bash
git clone <repository-url>
cd chat-app-lab
```

Install dependencies:

```bash
flutter pub get
```

Configure the project with your Firebase project and provide the required platform-specific Firebase configuration files.

Run the application:

```bash
flutter run
```

## Application Overview

Crow Chat is organized around screens and reusable widgets. The application starts from `main.dart`, handles authentication through the authentication screen and form, and provides authenticated users with access to the dashboard, profile, and chat functionality.

The main application areas are:

- **Authentication** — handles login and user registration.
- **Dashboard** — provides the main authenticated landing screen and navigation.
- **Profile** — handles user profile information and profile images.
- **Chat** — displays real-time messages and provides the message composer.
- **Application flow** — provides the initial loading/splash screen and authentication state handling.

## Project Structure

```text
lib/
├── main.dart
├── screen/
│   ├── auth_screen.dart
│   ├── chat_screen.dart
│   ├── dashboard_screen.dart
│   └── splash_screen.dart
└── widgets/
    ├── auth_form.dart
    ├── user_picker_image.dart
    ├── chat/
    │   ├── chat_message_bubble.dart
    │   ├── empty_chat.dart
    │   ├── messages.dart
    │   └── new_message.dart
    └── profile/
        ├── profile_header.dart
        ├── profile_info.dart
        └── user_picker_image.dart
```

## Development Workflow

The project follows a Git-based development workflow. Application changes are developed in focused feature branches and merged into `main` after the feature is complete.

The repository also demonstrates:

- Feature branch development
- Branch merging
- Parallel branch development
- Merge conflict creation and manual resolution
- Stashing unfinished changes
- Correcting misplaced commits
- Amending commit messages
- Reflog-based commit recovery
- Annotated release tagging

## Application Configuration

The application uses Firebase services for authentication, user information, profile images, and chat data.

Firebase-related configuration is kept separate from the application UI code. Platform-specific Firebase configuration should be supplied when the application is prepared for execution.

The chat functionality relies on authenticated users and Firestore data.

## Git Repository

The repository uses `main` as the primary branch.

Major development branches include:

- `feature/chat-core`
- `feature/login`
- `feature/profile`
- `feature/profile-ui`
- `feature/dashboard`

Additional exercise-specific branches may be present as part of the Git laboratory workflow.

## Release

The completed project is marked with the annotated Git release tag:

```text
v1.0
```

The tag represents the final project state submitted for the Git laboratory exercise.
