## 1. Coding Guidelines
The HOMES application follows a consistent coding standard to ensure readability, maintainability, scalability, and reliability across all modules.



## 2 Project Structure
The application is organized into logical modules. Each module is responsible for a single business function.

Example:

Patient Registration
Appointment
Phone Appointment
Phone Postpone
Patient Postpone
OP Billing
Requisition
Advance & Refund
IP Consultation
Bed View
Concession
Patient History
Patient Info
Advance Search
Reports


Each module contains:

User Interface
Business Logic
Database Access
Report Files
Validation





## 3 Error Handling
Always catch exceptions where required.

try
{
    SavePatient();
}
catch(Exception ex)
{
    LogError(ex);
    ShowMessage(ex.Message);
}

Rules

Never ignore exceptions.
Log all unexpected errors.
Display user-friendly messages.
Avoid exposing internal system information.




## 4 Validation Rules 
Validate all user input before processing.

Examples

Required fields
Phone number validation
Age validation
Duplicate patient checking
Date validation
Billing amount validation

Never rely only on database validation




## 5 Code Reusability
Avoid duplicate code.

Create reusable methods for common operations.

Example

LoadPatient()
LoadDoctor()
CalculateBill()
ValidatePatient()

Use helper classes whenever possible.




## 6 Comments
Write comments only when necessary.

Good

// Calculate total concession amount

Avoid

// Increment i
i++;

The code itself should be self-explanatory.







**--------------------------------- Printer Configuration -----------------------------------------**
**--------------------------------- Printer Configuration -----------------------------------------**
**--------------------------------- Printer Configuration -----------------------------------------**


## 7 Printer Configuration

The HOMES application supports configurable printers for different hospital operations. Printer settings should be managed centrally to ensure consistent printing behavior across all modules.

┌──────────────────────────────────────────────────────────────┐
│                    PRINT REQUEST INITIATED                   │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│                   Printing Types                             │
└──────────────────────────────────────────────────────────────┘
                │                                 │
      ┌─────────┘                                 └─────────┐
      ▼                                                     ▼
┌───────────────────────┐                    ┌────────────────────────┐
│    Jasper Printing    │                    │ Card / Label Printing  │
└───────────────────────┘                    └────────────────────────┘
      │                                                     │
      ▼                                                     ▼
┌──────────────────────────────────┐         ┌──────────────────────────────────┐
│        Platforms                 │         │      Uses Network Printing Only  │
└──────────────────────────────────┘         └──────────────────────────────────┘
      │                                                     │( Card and label layouts are designed using
 ┌────┴───────────────────────────────────┐                 │Zebra Designer and exported as JSON.The JSON
 ▼                                        ▼                 │template is then uploaded to the backend,wh-
┌──────────┐                        ┌──────────┐            │ere it is used for printing.Since different
│ Windows  │                        │ Android  │            │printer models may require different layouts
└──────────┘                        └──────────┘            │or command formats, a separate template
     │                                    │                 │should be created and configured for each
     ▼                                    ▼                 ▼  supported printer type.)  
┌──────────────────────────────┐   ┌──────────────────────────────┐
│ Read Windows Default Printer │   │ Send Print Request to Server │
└──────────────────────────────┘   └──────────────────────────────┘
     │                                     │
     ▼                                     ▼
┌──────────────────────────────┐   ┌──────────────────────────────┐
│ Send Jasper Report Directly  │   │ Server Processes             │
│ to Default Printer           │   │ Report                       │
└──────────────────────────────┘   └──────────────────────────────┘
     │                                     │
     ▼                                     ▼
┌──────────────────────────────┐   ┌──────────────────────────────┐
│ Printing Completed           │   │ Send to Configured Printer   │
└──────────────────────────────┘   └──────────────────────────────┘
                                                │
                                                ▼
                                   ┌──────────────────────────────┐
                                   │ Printing Completed           │
                                   └──────────────────────────────┘


 
 
 
                    Card / Label Printing Flow
                    ──────────────────────────

┌──────────────────────────────────────────────────────────────┐
│            Send Print Request to Print Server                │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│ Backend Selects Predefined Card / Label Template             │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│ Generate Print Output                                        │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│ Send Output to Configured Network Printer                    │
└──────────────────────────────────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│ Printing Completed                                            │
└──────────────────────────────────────────────────────────────┘