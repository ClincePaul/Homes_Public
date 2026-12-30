Hospital Patient Workflow

This document explains the complete lifecycle of a patient within the HOMES Hospital Management System, from the moment the patient visits the hospital until discharge. Understanding this workflow helps developers, testers, and support staff understand how different modules interact.

Patient
    │
    ▼
Patient Registration
    │
    ▼
Appointment Booking
    │
    ▼
Doctor Consultation
    │
    ├───────────────┐
    ▼               │
Admission Required? │
    │               │
 ┌──┴───┐           │
 │      │           │
Yes     No          │
 │      │           │
 ▼      ▼           │ 
Bed Allocation      │
 │                  │
 ▼                  │
IP Consultation     │
 │                  │
 ▼                  │
Requisition         │
 │                  │
 ▼                  │
Advance Payment     │
 │                  │
 ▼                  │
Treatment           │
 │                  │
 ▼                  │
Final Billing ◄─────┘
 │
 ▼
Payment
 │
 ▼
Medicine Collection
 │
 ▼
Discharge
 │
 ▼
Patient History Updated




Step 1: Patient Visits the Hospital

The workflow begins when a patient arrives at the hospital or contacts the reception.

Patients can:

Walk into the hospital.
Call the hospital for an appointment.
Return for a follow-up consultation.
Visit for emergency treatment.

The receptionist is responsible for verifying whether the patient already exists in the system.This can be check inside registration screen

## Step 2: Patient Registration

Module Used
Patient Registration

If the patient is new, the receptionist creates a new patient record.
The system stores information such as:

Patient Name
Age
Gender
Mobile Number
Address
House Name
Guardian Details
Identification Details
etc

The application checks for duplicate patients using:

Phone Number
First Name
House Name

After successful registration, a unique Patient ID is generated.

Existing patients can be searched and their information can be Edited using (Edit Details Option)instead of creating duplicate records.



## Step 3: Appointment Booking

Modules Used
Appointment
Phone Appointment

Once the patient is registered, an appointment is booked with the appropriate doctor.
During booking, the receptionist selects:

Department
Doctor
Appointment Date
Time Slot
Token Number

The system automatically checks:

Doctor availability
Existing appointments
Available tokens
Future booking limits


Appointments can also be booked:
At the reception Through phone calls , This can be done using (Phone Appointment Option)


If necessary, appointments can later be postponed or preponed using:
Phone Postpone -----> comes under Phone Appointment
Patient Postpone ---> comes under Normal Appointment


## Step 4: Doctor Consultation

The patient visits the doctor's consultation room.

The doctor reviews:

Patient Information
Previous Consultation History
Previous Admissions
Previous Appointments
Previous Bills
Medical History

After examination, the doctor decides the next course of action.

Possible outcomes include: [Below kind of actions will be done using another application **NOT IN HOMES** ]

Patient is healthy and discharged after consultation.
Laboratory tests are required.
Medicines are prescribed.
Admission to the hospital is required.


## Step 5: Admission Decision

The doctor determines whether inpatient admission is necessary.
If Admission Is Not Required
The patient proceeds directly to billing.

When a doctor prescribes investigations (e.g., blood sugar test, X-ray, etc.) in the EMR application, those investigations will automatically be displayed in the OP Billing screen of HOMES. This will occur only if the investigations have been prescribed and saved in the EMR application.

Flow:
Consultation
      │
      ▼
OP Billing
      │
      ▼
Payment
      │
      ▼
Medicine
      │
      ▼
Exit Hospital



## Step 6: Bed View

Module Used:
Bed View

Patient admission and bed allocation are performed through a separate application and cannot be done in HOMES.

The **Bed View** module in HOMES provides a comprehensive overview of bed occupancy across the hospital, including:

* Vacant beds
* Occupied beds
* Reserved beds
* Discharged beds
* Retained beds
* Emergency beds

Users can view the total number of patients currently occupying beds, along with their admission and bed details. This module is intended for monitoring and tracking bed availability and patient occupancy only. Bed allocation, admission, and reassignment are not supported in HOMES.


## Step 7: Advance Payment

Module Used
Advance & Refund

Before treatment begins, the hospital may collect an advance payment.

Staff can:

Receive advance payments
Print receipts
Track payment history
Process refunds if required

This ensures financial tracking during inpatient care.



## Step 8: Inpatient Consultation

Module Used
IP Consultation

Doctors continue monitoring admitted patients.

Activities include:

Daily consultations
Treatment updates
Progress notes
Doctor rounds
Additional medical advice

All consultation records are stored for future reference.


## Step 9: OP Billing

Module Used:
OP Billing

The **OP Billing** module is used to generate bills for outpatient (OP) patients. Billing may include:

* Laboratory investigations
* Procedures
* Other outpatient services

The module also provides the following features:

* Generate patient bills
* View previous billing history
* Cancel previously generated bills from the **Previous Billing** section
* Print bills
* View patient billing reports
* Filter and search reports using the available report filters and search options



## Step 10: Requisition Billing

Module Used:
Requisition Billing

The **Requisition Billing** module is used to generate bills for admitted (inpatient) patients based on the requisitions raised during their hospital stay. Billing may include:

* Procedures
* Pharmacy items
* Other inpatient services

The module also provides the following features:

* Generate requisition bills
* View previous billing history
* Cancel previously generated bills from the **Previous Billing** section
* Print bills
* View patient billing reports
* Filter and search reports using the available report filters and search options



## Step 10: Overall Workflow

Overall Workflow Summary
Patient
   │
   ▼
Patient Registration
   │
   ▼
Appointment Booking
   │
   ▼
Doctor Consultation
   │
   ├───────────── No Admission ──────────────┐
   │                                         │
   ▼                                         ▼
Admission Required?                    OP Billing
   │                                         │
   ▼                                         ▼
Bed Allocation                         Payment
   │                                         │
   ▼                                         ▼
Advance Payment                      Medicine Collection
   │                                         │
   ▼                                         ▼
IP Consultation                      Visit Completed
   │
   ▼
Requisition
   │
   ▼
Final Billing
   │
   ▼
Payment
   │
   ▼
Discharge
   │
   ▼
Patient History Updated