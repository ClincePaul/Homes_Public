## Folder Structure Overview

The HOMES application follows a modular folder structure where each hospital module maintains its own **View**, **Model**, and **Controller** files. This organization improves maintainability, scalability, and makes it easier to manage individual features independently.


HOMES Application
│
└── lib/
│    │
│    ├── constants/
│    │   └── Application constants such as colors, footer text, asset references, etc.
│    │
│    │
│    │
│    ├── services/
│    │   ├── Automatic logout service
│    │   └── HTTP service (Hospital domain configuration is updated here)
│    │
│    │
│    │
│    ├── view/
│    │   ├── registration/
│    │   │   └── Patient registration screens
│    │   │
│    │   ├── appointment/
│    │   │   └── Appointment management screens
│    │   │
│    │   ├── op_billing/
│    │   │   └── OP billing screens
│    │   │
│    │   ├── requisition/
│    │   │   └── Requisition billing screens
│    │   │
│    │   ├── bed_view/
│    │   │   └── Bed management screens
│    │   │
│    │   └── Other module screens
│    │
│    │
│    │
│    ├── controllers/
│    │   ├── registration/
│    │   │   └── Registration related controllers
│    │   │
│    │   ├── appointment/
│    │   │   └── Appointment related controllers
│    │   │
│    │   ├── billing/
│    │   │   └── Billing related controllers
│    │   │
│    │   ├── requisition/
│    │   │   └── Requisition related controllers
│    │   │
│    │   └── Other module controllers
│    │
│    │
│    │
│    ├── model/
│    │   ├── registration/
│    │   │   └── Registration data models
│    │   │
│    │   ├── appointment/
│    │   │   └── Appointment data models
│    │   │
│    │   ├── billing/
│    │   │   └── Billing data models
│    │   │
│    │   ├── requisition/
│    │   │   └── Requisition data models
│    │   │
│    │   └── Other module models
│    │
│    │
│    │
│    ├── utils/
│    │   └── Common utilities such as date converters and input formatters etc
│    │
│    │
│    │
│    ├── theme/
│    │   └── Application theme configurations such as animations and font sizes
│    │
│    │
│    │
│    ├── providers/
│    │   └── State management providers
│    │
│    │
│    │
│    ├── config/
│    │   └── Application configuration files
│    │
│    │
│    │
│    └── global_widgets/
│        └── Reusable widgets shared across multiple screens
│
│
├── android/
│
├── ios/
│
│
├── assets/
│    └── Contains application resources such as images, icons, logos etc
│
│
├── pubspec.yaml
│    └── Manages application dependencies, assets, and project configuration.
│
│
└── README.md




# Folder Responsibilities

## lib/
The `lib` folder contains the complete source code of the HOMES Flutter application. All application modules, UI components, data models, controllers, configurations, and reusable components are maintained inside this folder.



## view/
The `view` folder contains all user interface screens of the application.
Each module has its own separate folder containing related screens.

Example:

view/
 └── registration/
      ├── patient_registration_screen.dart
      └── registration_widgets.dart

Responsibilities:

* Display application screens
* Handle user interactions
* Present data received from controllers
* Manage UI components



## controllers/
The `controllers` folder contains controllers responsible for handling communication between the UI and application data.
Each module has its own controller folder.

Example:

controllers/
 └── registration/
      └── registration_controller.dart


Responsibilities:

* Fetch data from APIs
* Handle user actions
* Process responses
* Communicate with models
* Provide required data to views



## model/
The `model` folder contains data models used throughout the application.
Each module maintains its own models.

Example:

model/
 └── registration/
      └── patient_model.dart

Responsibilities:

* Define application data structures
* Convert API responses into Dart objects
* Maintain structured data representation



## services/
Contains reusable services used for application-level operations.
Examples:

* API communication
* Network handling
* Common service operations



## providers/
Contains provider classes used for state management and managing application-level data changes.


## theme/
Contains application theme-related configurations.

Examples:

* Colors
* Fonts
* Text styles
* Common UI styling




## constants/
Contains fixed application values.

Examples:
* API constants
* Application strings
* Configuration values



## config/
Contains application configuration files required for initialization and environment settings.



## utils/
Contains reusable helper functions and utility classes.

Examples:

* Date formatting
* Validation helpers
* Common methods


## global_widgets/
Contains reusable UI components shared across multiple modules.

Examples:

* Custom button
* Custom text fields
* Common dialogs
* Shared UI components


## Platform Folders
### android/
Contains Android-specific configuration and build files.



### ios/
Contains iOS-specific configuration and build files.



### assets/
Contains application resources such as images, icons, and other static files.



### pubspec.yaml
Flutter project configuration file containing dependencies, assets, and package information.



### README.md
Contains project-level information and setup instructions.
