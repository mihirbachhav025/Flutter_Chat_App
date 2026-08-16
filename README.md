# Chat App

A Flutter-based real-time chat application built with Firebase. The application provides user authentication, profile image support, and a Firestore-backed chat interface.

## Features

* User registration and login with Firebase Authentication
* Profile image selection during registration
* Firebase-backed user profiles
* Real-time chat messages using Cloud Firestore
* Message bubbles with sender information
* Authentication state handling
* Splash/loading screen
* Responsive chat interface
* Application settings and user preferences

## Technology Stack

* **Flutter** — Cross-platform application framework
* **Dart** — Application programming language
* **Firebase Authentication** — User registration and authentication
* **Cloud Firestore** — Real-time chat and user data
* **Firebase Storage** — Profile image storage
* **Firebase Cloud Messaging** — Notification support

## Requirements

Before setting up the project, install:

- Flutter SDK
- Dart SDK
- Git
- Visual Studio Code or Android Studio
- Android/iOS development environment if running on a device or emulator

A Firebase project is also required for the application's backend functionality.

## Application Overview

Crow Chat is organized around a small set of screens and reusable widgets. The application starts from `main.dart`, handles authentication through the authentication screen and form, and provides a chat interface for displaying and sending messages.

The main application areas are:

- **Authentication** — handles login and user registration.
- **Profile** — handles user profile information and profile images.
- **Chat** — displays messages and provides the message composer.
- **Application flow** — provides the initial loading/splash screen and authentication state handling.

The project is structured so that screens are kept separate from reusable widgets, making individual parts of the application easier to modify and extend.

## Project Structure

```text
lib/
├── main.dart
├── screen/
│   ├── auth_screen.dart
│   ├── chat_screen.dart
│   └── splash_screen.dart
└── widgets/
    ├── auth_form.dart
    ├── user_picker_image.dart
    └── chat/
        ├── message_bubble.dart
        ├── messages.dart
        └── new_message.dart

## Development Workflow

The project follows a simple Git-based development workflow. Application changes are developed in focused branches and merged into `main` after the feature is complete.

Related functionality is grouped into screens and reusable widgets under the `lib` directory. Changes should be kept focused so that individual commits describe a specific piece of work.

## Application Configuration

The application uses Firebase services for authentication, user information, and chat data.

Firebase-related configuration is kept separate from the application UI code. Platform-specific Firebase configuration should be supplied when the application is prepared for execution.

The chat functionality relies on authenticated users and Firestore data.