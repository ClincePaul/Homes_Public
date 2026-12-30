# Technology Stack


## Development Framework

#Flutter
**Flutter** is used as the primary framework for developing the HOMES application.

Responsibilities:
* Building cross-platform desktop application interfaces
* Creating responsive user interfaces
* Managing screens, widgets, and UI components
* Providing smooth user interactions

## Programming Language
Dart
**Dart** is the programming language used for Flutter application development.

Responsibilities:

* Application logic implementation
* Creating models and controllers
* Handling data processing
* Managing application workflows


## Architecture Pattern
MVC (Model-View-Controller)

## Supported Platforms
The application is designed as a cross-platform solution supporting:

* Windows
* Android
* iOS   --> (Not Currently Supported)
* Web   --> (Not Currently Supported)
* macOS --> (Not Currently Supported)
* Linux --> (Not Currently Supported)


## Frontend
Flutter is used as the primary framework for developing the application interface.

Advantages:

* Single codebase for multiple platforms
* High performance
* Responsive user interface
* Consistent experience across devices
* Faster development and maintenance


## Programming Language
Dart is used for application development.
Dart provides:

* Object-oriented programming support
* Strong typing
* Efficient application performance
* Seamless Flutter integration



## Architecture
The application follows MVC (Model-View-Controller) architecture.
MVC separates application responsibilities into three major components:

## Model
Responsible for:

* Patient data models
* Billing information models
* Appointment data
* API data handling
* Etc

## View
Responsible for:

* Hospital staff user interface
* Screens
* Forms
* Tables
* Reports
* User interactions
* Etc

## Controller
Responsible for:

* Application business logic
* Processing staff actions
* Managing communication between View and Model
* Handling validations and workflows
* Etc





# Backend Communication

## REST API
The application communicates with backend hospital services using REST APIs.

Responsibilities:
* Fetching patient information
* Retrieving billing details
* Loading appointment data
* Accessing reports and hospital records
* Sending and receiving application data





# State Management

## Provider
Provider is used for managing application state.

Usage:

* Managing application-level changes
* Updating shared data across screens
* Handling dynamic UI updates





# Networking

## HTTP Service
The application uses HTTP services for communication between the Flutter application and backend APIs.

Responsibilities:

* Sending API requests
* Receiving server responses
* Handling API communication
* Managing hospital domain configuration





# UI Components

## Flutter Widgets
Flutter's widget system is used to create reusable and interactive user interface components.

Usage:
* Forms
* Buttons
* Tables
* Dialogs
* Custom reusable components





# Data Handling

## JSON Parsing
JSON data received from backend APIs is converted into Dart model objects.

Usage:
* Patient data mapping
* Billing information handling
* Appointment details
* Report data processing



# Development Tools

## Development Environment
Tools used for application development:
* Android Studio / Visual Studio Code
* Flutter SDK
* Dart SDK



# Build Platforms

## Android
Contains Android-specific application configuration and build settings.

## Windows
Contains Windows-specific application configuration and build settings.




# Summary
The HOMES application uses Flutter and Dart to provide a scalable hospital management interface. The MVC architecture, REST API communication, Provider state management, and modular project structure help maintain a clean, maintainable, and extensible application.
