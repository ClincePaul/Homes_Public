## 1. Deployment Guide
This section describes the deployment process for both the Windows Desktop and Android APK versions of the HOMES application.



## 2. Pre-Deployment Checklist
Before creating a release:

Update the application version for the Windows Desktop build.
Update the application version for the Android APK build.
Verify that all required features have been tested.
Ensure no debug configurations are included in the release.


┌──────────────────────────────────────────────────────────────┐
│                  START DEPLOYMENT PROCESS                    │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│ Update Application Version                                   │
│ • Windows Desktop                                            │
│ • Android APK                                                │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
                 ┌───────────────────────────┐
                 │ Select Build Platform     │
                 └───────────────────────────┘
                      │                 │
          ┌───────────┘                 └───────────┐
          ▼                                         ▼
┌──────────────────────────┐          ┌──────────────────────────┐
│ Build Windows Desktop    │          │ Build Android APK        │
└──────────────────────────┘          └──────────────────────────┘
          │                                         │
   flutter build windows              flutter build apk --target-platform=android-arm64 --split-per-abi
          │                                         │
          ▼                                         ▼
┌──────────────────────────┐          ┌──────────────────────────┐
│ Copy Complete Build      │          │       APK Generated      │
│ Output                   │          └──────────────────────────┘
└──────────────────────────┘                    │
          │                                     │
          ▼           Create Release Folder     ▼
┌────────────────────────────────────────────────────────────────────────────────┐                      
│Homes_Desktop_<Hospital>-DD-MM-YYYY    │    Homes_APK_<Hospital>-DD-MM-YYYY     │=> Name it like this
└────────────────────────────────────────────────────────────────────────────────┘
          │                                     │
          ▼                                     ▼
┌──────────────────────────┐          ┌──────────────────────────┐
│ Compress Folder as ZIP   │          │ APK Ready for Upload     │
└──────────────────────────┘          └──────────────────────────┘
          │                                     │
          └──────────────────┬──────────────────┘
                             ▼
┌──────────────────────────────────────────────────────────────┐ => for generating the link
│ Upload Release File                                          │
│                                                              │
│ • EasyUpload                                                 │
│ • GitHub Releases                                            │
│ • Any Approved File Hosting Service                          │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│                  Generate Download Link                      │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│         Share Download Link with Hospital IT Team            │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│                    DEPLOYMENT COMPLETED                      │
└──────────────────────────────────────────────────────────────┘