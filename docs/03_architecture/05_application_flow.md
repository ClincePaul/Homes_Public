# 7. Application Flow

The HOMES application follows a user-centric workflow that enables hospital staff to securely access the system and navigate to various hospital management modules from a centralized dashboard.

## Application Flow Diagram

                                    Start
                                      │
                                      ▼
                                 User Login
                                      │
                         ┌────────────┴────────────┐
                         │                         │
                         ▼                         ▼
                 Forgot Password?            Login Successful
                         │                         │
                         ▼                         ▼
                  Reset Password               Dashboard
                         │                         │
                         └────────────┬────────────┘
                                      │
                                      ▼
                    ┌──────────────────────────────────────┐
                    │           Dashboard Home             │
                    ├──────────────────────────────────────┤
                    │ Top Section                          │
                    │ • Select Hospital                    │─> These options are located at the top right
                    │ • Select Financial Year              │   corner of the dashboard
                    │ • Select Label Printer               │
                    │ • Select Card Printer                │
                    │ • Select Network Printer             │
                    └──────────────────────────────────────┘
                                      │
                                      ▼
                    ┌──────────────────────────────────────┐
                    │         Available Modules            │
                    ├──────────────────────────────────────┤
                    │ • Patient Registration               │
                    │ • Phone Appointment                  │
                    │ • Phone Postpone                     │
                    │ • Appointment                        │
                    │ • Patient Postpone                   │
                    │ • Homes Report                       │
                    │ • OP Billing                         │──> These are the primary options of HOMES
                    │ • Requisition                        │
                    │ • Advance & Refund                   │
                    │ • IP Consultation                    │
                    │ • Bed View                           │
                    │ • Patient Block & Unblock            │
                    │ • Concession                         │
                    │ • Advance Search                     │
                    │ • Patient Info                       │
                    │ • Patient History                    │
                    │ • Due Entry                          │
                    │ • Due Collection                     │
                    └──────────────────────────────────────┘
                                      │
                                      ▼
                        User selects any required module
                                      │
                                      ▼
                        Perform Module-Specific Operations
                                      │
                                      ▼
                              Return to Dashboard
                                      │
                   ┌──────────────────┴──────────────────┐
                   │                                     │
                   ▼                                     ▼
             Help (App Bar Menu)                       Logout --> [ The application includes an automatic
                   │                                     │        logout feature at 12:00 AM,which helps
                   │                                     │        fetch the updated dates for            
                   ▼                                     ▼        the new day ] 
         User Guide / Application Help                  End      



## Workflow Description

### Step 1: User Login

Users authenticate using their assigned credentials. If a user forgets their password, they can access the **Forgot Password** option to reset it. After successfully changing the password, the user returns to the login screen and signs in using the updated credentials.


### Step 2: Dashboard

After successful authentication, users are redirected to the **Dashboard**, which serves as the central navigation hub of the HOMES application.

The dashboard allows users to configure application settings before accessing any module, including:

* Hospital selection
* Financial year selection
* Label printer selection
* Card printer selection
* Network printer selection

The bottom section of the dashboard displays shortcuts to all available hospital management modules.


### Step 3: Module Navigation
From the dashboard, users can open any module based on their assigned role and operational requirements.

Available modules include:

* Patient Registration
* Phone Appointment
* Phone Postpone
* Appointment
* Patient Postpone
* HOMES Report *(Work in Progress)*
* OP Billing
* Requisition
* Advance & Refund
* IP Consultation
* Bed View
* Patient Block & Unblock
* Concession
* Advance Search
* Patient Info
* Patient History
* Due Entry
* Due Collection

Each module provides specialized functionality for managing hospital operations. Users can complete the required tasks within a module and then return to the dashboard to access another module.


### Step 4: Module Operations
Each module supports specific hospital workflows. Depending on the selected module, users can perform operations such as:

* Registering new patients
* Booking or rescheduling appointments
* Generating outpatient and inpatient bills
* Managing advances and refunds
* Viewing patient information and medical history
* Monitoring bed occupancy and patient admissions
* Applying patient concessions
* Blocking or unblocking patient records
* Searching patient records
* Viewing operational reports
* Managing due entries and collections

After completing an operation, users are returned to the dashboard, where they can continue working with other modules.



### Step 5: Help
If users require assistance while using the application, they can access the **Help** option available from the application menu in the App Bar.

The Help section provides guidance on using the application and explains the functionality of different modules to assist new and existing users.


### Step 6: Logout

Once all required operations have been completed, users can securely log out of the HOMES application. Logging out terminates the current user session and returns the application to the login screen.
