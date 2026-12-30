# 6. High-Level Application Architecture

The HOMES application follows the **Model-View-Controller (MVC)** architectural pattern. MVC separates the application into three independent layers—**Model**, **View**, and **Controller**—each with a specific responsibility. This separation improves code organization, simplifies maintenance, enhances scalability, and makes the application easier to test and extend.

The architecture ensures that the user interface remains independent of the application's business logic and data management, resulting in a clean and modular codebase.



## MVC Architecture Overview


                   Hospital Staff
                         │
                         ▼
                  ┌─────────────┐
                  │    View     │
                  │ Flutter UI  │
                  └──────┬──────┘
                         │
              User Action│
                         ▼
                  ┌─────────────┐
                  │ Controller  │
                  │ Data Fetch  │
                  │ Validation  │
                  └──────┬──────┘
                         │
                 API Requests
                         ▼
                  ┌─────────────┐
                  │    Model    │
                  │ API Models  │
                  │ Data Objects│
                  └──────┬──────┘
                         │
                         ▼
                  Backend REST APIs
                         │
                         ▼
                  Hospital Database



# MVC Components

## 1. View Layer

The **View** layer represents everything visible to the user. It consists of Flutter screens, widgets, dialogs, forms, tables, navigation menus, and dashboards.

The View is responsible only for presenting data and collecting user input. It does not contain business logic or data processing.

### Responsibilities

* Display application screens
* Collect user input
* Display API responses
* Navigate between screens
* Show loading indicators
* Display validation messages
* Display success and error messages

### Examples

* Login Screen
* Dashboard
* Patient Search
* OP Billing
* Requisition Billing
* Bed View
* Reports
* Pharmacy
* Laboratory Screens

The View communicates directly with the Controller whenever user interaction occurs.





## 2. Controller Layer

The **Controller** layer acts as the communication bridge between the View and the Model.

In the HOMES application, the Controller is primarily responsible for **fetching data from backend APIs**, processing responses, validating requests when required, and updating the user interface.

Whenever a user performs an action, such as searching for a patient, opening the dashboard, viewing reports, or generating billing information, the request is first handled by the Controller.

The Controller then:

* Receives user requests from the View
* Calls the required API endpoints
* Retrieves data from backend services
* Parses API responses
* Performs necessary validations
* Handles loading states
* Handles API exceptions
* Returns processed data back to the View

The Controller does not directly manage the user interface or database. Instead, it coordinates communication between the View and the Model.

### Typical Controller Operations

* Fetch patient details
* Fetch dashboard statistics
* Fetch billing information
* Retrieve laboratory reports
* Load pharmacy records
* Get bed availability
* Load user profile
* Fetch report data


## 3. Model Layer

The **Model** layer represents the application's data structure.
Models define how data received from backend APIs is stored and accessed within the application.

Each Model corresponds to a particular data entity returned by the backend, such as patient information, billing details, reports, laboratory results, or pharmacy records.

The Model layer is responsible for:

* Representing business objects
* Parsing JSON responses
* Converting JSON into Dart model objects
* Holding application data
* Providing structured data to Controllers

Typical models include:

* Patient Model
* Billing Model
* User Model
* Bed Model
* Report Model

The Model layer contains no user interface logic.


# Request Flow

The following diagram illustrates how data flows through the application when a user performs an action.

             Hospital Staff
                    │
                    ▼
            User taps a screen
                    │
                    ▼
              Flutter View
                    │
                    ▼
                Controller
         (API call / Data Fetching)
                    │
                    ▼
                  Model
           (Parse API Response)
                    │
                    ▼
            Backend REST API
                    │
                    ▼
             Hospital Database
                    │
                    ▼
             Response Returned
                    │
                    ▼
                  Model
                    │
                    ▼
                Controller
                    │
                    ▼
                Flutter View
                    │
                    ▼
         Updated Information Displayed


# Example Workflow

The following example demonstrates how MVC works when a user searches for a patient.

           Hospital Staff
                 │
                 ▼
          Enter Patient ID
                 │
                 ▼
        Patient Search Screen
                 │
                 ▼
       Controller receives request
                 │
                 ▼
      Controller calls Patient API
                 │
                 ▼
        Backend returns JSON
                 │
                 ▼
         Model parses JSON
                 │
                 ▼
    Controller receives Patient Model
                 │
                 ▼
   Patient details displayed on screen




# Architecture Benefits
The MVC architecture provides several advantages for the HOMES application.


### Separation of Responsibilities
Each layer has a clearly defined responsibility.

* View handles presentation.
* Controller manages communication and data fetching.
* Model represents application data.

This separation reduces code complexity.


### Easier Maintenance
Since UI, data handling, and business logic are separated, changes made to one layer have minimal impact on the others.


### Improved Scalability
New modules such as Pharmacy, Laboratory, Billing, Reports, or Bed Management can be added without significantly affecting existing components.



### Better Code Reusability
Controllers and Models can be reused across multiple screens, reducing duplicate code and improving consistency.



### Cleaner Project Structure
Organizing the application into MVC layers results in a more structured and readable project, making it easier for developers to understand and contribute to the codebase.


# Overall Architecture Summary

                    HOMES Application
                            │
      ┌─────────────────────┼─────────────────────┐
      │                     │                     │
      ▼                     ▼                     ▼
   View Layer         Controller Layer      Model Layer
 (Flutter UI)        (API Communication)    (Data Models)
      │                     │                     │
      └───────────────┬─────┴─────────────────────┘
                      │
                      ▼
               Backend REST APIs
                      │
                      ▼
             Hospital Database Server

The HOMES application uses this MVC architecture to provide a modular, maintainable, and scalable foundation. By separating user interface components, API communication, and data models into distinct layers, the application ensures cleaner code organization, easier maintenance, and efficient interaction with backend hospital management services.
