# Build Guide

## Overview
The HOMES application is developed using Flutter and supports desktop deployment. The build process compiles the Flutter source code into a release executable that can be distributed and installed on hospital systems.

This document describes the steps required to generate a production-ready build of the HOMES application.



# Build Prerequisites
Before generating a build, ensure that the following requirements are met:

* Flutter SDK is installed and configured.
* Dart SDK is available (included with Flutter).
* Desktop support is enabled for the target platform.
* All project dependencies have been downloaded.
* The correct hospital domain and configuration settings have been updated.
* The project compiles successfully without errors.



# Verify Flutter Installation
Run the following command to verify that Flutter is installed correctly:

flutter doctor
    |
    |
Resolve any issues reported before proceeding.



# Download Project Dependencies
Fetch all project dependencies before building the application:

flutter pub get



# Clean Previous Build
It is recommended to clean previous build files before generating a new release build.

flutter clean
    |
Then download dependencies again:
    |
flutter pub get



# How To Build Application
Generate the release build using the appropriate command for the target platform.

                                    ┌──────────────┐
                                    │    Build     │
                                    └──────┬───────┘
                                           │
                    ┌──────────────────────┴────────────────────────┐
                    │                                               │
                    ▼                                               ▼
         ┌────────────────────┐                           ┌────────────────────┐
         │   Build Windows    │                           │   Build Android    │
         └─────────┬──────────┘                           └─────────┬──────────┘
                   │                                                │
        ┌──────────┴───────────────┐                                │
        │                          │                                │
        ▼                          ▼                                ▼ (No Config File)
┌────────────────────┐     ┌────────────────────┐          ┌────────────────────┐
│ With Config File   │     │ Without Config File│          │ Standard Build     │
└────────────────────┘     └────────────────────┘          └────────────────────┘
          │                          │                              │
┌────────────────────┐     ┌────────────────────┐          ┌────────────────────┐
│      Start         │     │        Start       │          │       Start        │
└─────────┬──────────┘     └─────────┬──────────┘          └─────────┬──────────┘
          │                          │                               │  
          ▼                          ▼                               ▼
┌────────────────────┐     ┌────────────────────┐           ┌────────────────────┐
│ Open HOMES Project │     │ Open HOMES Project │           │ Open HOMES Project │
└────────────────────┘     └─────────┬──────────┘           └────────┬───────────┘
          │                          │                               │
          ▼                          ▼                               ▼
┌─────────────────────┐    ┌─────────────────────┐          ┌─────────────────────┐
│Open httpservice.dart│    │Open httpservice.dart│          │Open httpservice.dart│
└─────────────────────┘    └─────────────────────┘          └─────────────────────┘
          │                          │                               │
          ▼ At top        [dont forget to change version]            ▼ [dont forget to change version]
┌─────────────────────┐    ┌───────────────────────┐        ┌───────────────────────┐
│Uncomment Config Code│    │Uncomment the buildable│        │Uncomment the buildable│
└─────────────────────┘    │hospital configuration │        │hospital configuration │             
          │                |sections code.         │        │sections code.         │
          ▼                └───────────────────────┘        └───────────────────────┘
┌──────────────────────┐             │                                │
│Comment Other Map     │             ▼                                ▼
|sections              │    ┌──────────────────────┐        ┌──────────────────────┐
└──────────────────────┘    | Save Source File     │        | Save Source File     │ 
          │                 └──────────────────────┘        └──────────────────────┘
          ▼                           │                               │
┌──────────────────────┐              ▼                               ▼ 
│ Save Source File     │    ┌──────────────────────┐        ┌──────────────────────┐
└──────────────────────┘    │ flutter build windows│        │ flutter build APK    │
          │                 │  (terminal cmd)      │        └──────────────────────┘
          ▼ Inside Terminal └──────────────────────┘                  │ (for 62 bit use belowo code
┌──────────────────────┐              │                               │  flutter build apk
│ flutter build windows│              ▼                               │  --target-platform=android-arm64
│   (terminal cmd)     │    ┌──────────────────────┐                  │  --split-per-abi)
└──────────────────────┘    │ Build Completed      │                  ▼ 
          │                 └──────────────────────┘        ┌──────────────────────┐ 
          ▼                                                 │ Build Completed      │ 
┌──────────────────────┐                                    └──────────────────────┘ 
│ Build Completed      │
└──────────────────────┘
          │
          ▼
(inside build folder,run
exe file
)        
┌──────────────────────┐
│ Launch Release App   │        
└──────────────────────┘
          │
          ▼
( Note:
After the first execution
of the `.exe` file, a 
`config.json` file will be
automatically generated in 
the same folder as the
 executable.)
┌───────────────────────┐
│config.json Generated  │
└───────────────────────┘
           │
           ▼
┌───────────────────────┐
│Close the Application  │
└───────────────────────┘
           │
           ▼
┌───────────────────────┐
│ Open Release Folder   │
└───────────────────────┘
           │
           ▼
┌───────────────────────┐
│   Edit config.json    │
└───────────────────────┘
           │
           ▼
(Edit Below Details in the 
config.json file
)
┌─────────────────────────────────────────────────────────────────────────────────────────────────────┐
│ Configure:                                                                                          │
│ • isTestServer    =  (Set this value to true for Jescon testing and false for all live builds.)     │
│ • Domain          =  (eg : reg.amalaims.org ,Do not include the http://, https://, or port number.  │
│                            They are added automatically. )                                          │
│ • Port            =  (eg : 5055)                                                                    │
│ • Module No.      =  (eg : 8)                                                                       │
│ • Version         =  (eg : 2026072101 , confirm it with backend before chnaging the version)        │
│ • Enable OTP      =  (eg : true , if it is true then app will start sending otp to patients)        │
│ • otp_org_name    =  (eg : AMAY)                                                                    │
│ • databasename    =  (eg : AMAYDBC00.dbo)                                                           │
│ • linkedHospitalToDomain = (eg :http://reg.amalaims.org:9898) //here giev full domain include port  │
│ • linkedFromHospitalName = (eg : amala ayurveda)                                                    │
└─────────────┬───────────────────────────────────────────────────────────────────────────────────────┘
              │
              ▼
┌────────────────────────────┐
│ Ready for Deployment       │
└────────────────────────────┘




## NOTE
Inside the `httpservice.dart` file, multiple hospital configuration map functions are available.

### Normal Build Process

For a normal build:

- Uncomment only the required hospital configuration map that you want to build.
- Ensure that all other hospital configuration map sections remain commented.
- After selecting the required hospital configuration, proceed with the build process.

### Build With Configuration File
If you need to generate the application with a `config.json` file, follow the configuration build flowchart provided above.

The required configuration values for `config.json` are available inside the respective hospital map function in the `httpservice.dart` file.

Example:

If you are creating a live build for **Amala Hospital**:

1. Follow the configuration file generation flowchart.
2. Generate the `config.json` file.
3. Add the required values from the **Amala Hospital map function** available in `httpservice.dart`.
4. Save the configuration file and proceed with deployment.

Ensure that the correct hospital configuration details are used while generating builds to avoid incorrect API connections or application settings.


# Build Output
After a successful build, the generated executable can be found in the platform-specific build directory.

Example (Windows):

build/
└── windows/
    └── x64/
        └── runner/
            └── Release/


The Release folder contains the executable and all required supporting files.


# Configuration Before Build
Before creating the final build, verify the following:

* Hospital domain is correctly configured.
* Required configuration files have been generated.
* API endpoints are updated.
* Assets are included.
* Application version has been updated.
* Required fonts and images are available.



# Build Verification
After generating the build:

* Launch the executable.
* Verify successful login.
* Verify API connectivity.
* Verify module navigation.
* Test printing functionality.
* Verify report generation.
* Confirm application settings are loaded correctly.



# Release Checklist
Before distributing the application, ensure that:

* All project dependencies are updated.
* No compilation errors exist.
* Release build completes successfully.
* Application version is correct. **------[NB : CHNANGE VERSION FOR EVERY NEW BUILD]-------**
* Configuration files are updated.
* Hospital domain is verified.
* Printer configuration has been tested.
* Major modules have been tested.




# Troubleshooting
### Build Fails

Possible causes:

* Missing Flutter SDK
* Dependency issues
* Invalid project configuration
* Compilation errors
* Windows Build Issue: Missing DLL Files

In Windows builds, there is a possibility of encountering **missing DLL file errors** when running the generated application.

1. Identify the missing DLL file mentioned in the error message.
2. Copy the required DLL file from a working system or another system
3. Paste the DLL file into the Windows Release folder (the same folder where the `.exe` file is located).
4. Restart the application and verify that it runs successfully.



### Missing Dependencies
If dependency errors occur:

flutter pub get



# Summary
The Flutter build process compiles the HOMES application into a production-ready desktop executable. Following the recommended build procedure ensures that the generated application is stable, correctly configured, and ready for deployment within the hospital environment.
