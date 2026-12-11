
# 🏥 HOSPITAL MANAGEMENT SYSTEM
### MySQL Database Management Project

**Organize hospital data. Manage records. Understand the system.**

![MySQL](https://img.shields.io/badge/Database-MySQL%208.0-4479A1?style=flat-square&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-00599C?style=flat-square)
![Project](https://img.shields.io/badge/Project-Hospital%20Management-17365D?style=flat-square)
![Status](https://img.shields.io/badge/Status-Completed-2E8B57?style=flat-square)

---

## 📌 About the Project

The **Hospital Management System** is a database project developed using MySQL. It is designed to manage important hospital operations, including patient registration, doctor information, appointments, medical records, billing, and departments.

The project demonstrates how SQL can be used to organize related information, maintain data accuracy, and retrieve useful information through database queries.

It applies practical database concepts such as CRUD operations, primary keys, foreign keys, joins, subqueries, aggregate functions, and advanced SQL queries.

---

## 🎯 Project Objectives

- Manage patient information and registration records.
- Maintain doctor details and specializations.
- Organize appointments between patients and doctors.
- Store medical records and treatment information.
- Manage hospital billing and payment details.
- Organize departments and doctor assignments.
- Generate useful information using SQL queries.

---

## 🗂️ Database Structure

**Database Name:** `hospital_management_system`

The database contains seven related tables:

| Table | Purpose |
|---|---|
| `patients` | Stores patient information |
| `doctors` | Stores doctor details |
| `appointments` | Manages patient appointments |
| `medical_records` | Stores diagnosis and treatment details |
| `billing` | Maintains billing and payment records |
| `departments` | Stores hospital department details |
| `doctor_department` | Connects doctors with departments |

---

## 🔗 Entity Relationship Diagram

The following diagram represents the main relationships between the database tables.

```mermaid
erDiagram
    PATIENTS ||--o{ APPOINTMENTS : books
    DOCTORS ||--o{ APPOINTMENTS : attends
    PATIENTS ||--o{ MEDICAL_RECORDS : has
    DOCTORS ||--o{ MEDICAL_RECORDS : creates
    APPOINTMENTS ||--o| BILLING : generates
    PATIENTS ||--o{ BILLING : receives
    DOCTORS ||--o{ DOCTOR_DEPARTMENT : assigned
    DEPARTMENTS ||--o{ DOCTOR_DEPARTMENT : includes
```

---

## ⚙️ How the System Works

```mermaid
flowchart TD
    A([Hospital Management System])
    A --> B[Patient Registration]
    A --> C[Doctor Management]
    B --> D[Appointment Booking]
    C --> D
    D --> E[Medical Records]
    E --> F[Billing and Payments]
    C --> G[Department Management]
    G --> H[Doctor Department Assignment]
    F --> I([Database Reports])
```

---

## 🧠 Project Mind Map

```mermaid
mindmap
  root((Hospital Management System))
    Patients
      Registration
      Personal Details
    Doctors
      Specialization
      Experience
      Consultation Fees
    Appointments
      Booking
      Status
    Medical Records
      Diagnosis
      Prescription
      Treatment
    Billing
      Amount
      Payment Status
    Departments
      Department Details
      Doctor Assignment
    SQL Concepts
      CRUD
      Joins
      Subqueries
      Aggregate Functions
      CTEs
      Window Functions
```

---

## 💻 SQL Concepts Used

| Concept | Application |
|---|---|
| CREATE | Creating database tables |
| INSERT | Adding records |
| SELECT | Retrieving information |
| UPDATE | Modifying existing records |
| DELETE | Removing records |
| WHERE | Filtering records |
| ORDER BY | Sorting information |
| GROUP BY | Grouping related records |
| HAVING | Filtering grouped results |
| JOIN | Retrieving related table information |
| Subqueries | Using queries inside other queries |
| Aggregate Functions | COUNT, SUM, AVG, MAX, MIN |
| CASE | Applying conditional logic |
| CTEs | Organizing complex queries |
| Window Functions | Performing analytical calculations |
| Primary Keys | Identifying unique records |
| Foreign Keys | Connecting related tables |

---

## 🔐 Database Relationships and Constraints

The project uses:

- Primary Key (PK) to uniquely identify records.
- Foreign Key (FK) to connect related tables.
- Database constraints to maintain data consistency.
- Cascading relationships to manage dependent records.

These concepts help maintain a structured and relational database.

---

## 🚀 How to Run the Project

1. Install MySQL and open MySQL Workbench.
2. Open the Hospital Management System SQL file.
3. Connect to your MySQL server.
4. Execute the SQL script.
5. Refresh the Schemas panel.
6. Select the `hospital_management_system` database.
7. Explore the tables and execute the queries.

---

## 📊 Main Modules

**Patient Management**
- Patient registration and personal information.
- Updating and retrieving patient records.

**Doctor Management**
- Doctor information and specialization.
- Consultation fees and experience.

**Appointment Management**
- Appointment scheduling.
- Patient and doctor appointment records.

**Medical Records**
- Diagnosis and prescriptions.
- Treatment and admission-related information.

**Billing Management**
- Billing information.
- Payment details and status.

**Department Management**
- Hospital department information.
- Doctor-to-department assignments.

---

## 📚 Learning Outcomes

Through this project, I practiced:

- Designing a relational database.
- Creating multiple connected tables.
- Understanding primary and foreign keys.
- Performing CRUD operations.
- Writing SQL queries for real-world scenarios.
- Using joins, subqueries, and aggregate functions.
- Applying advanced SQL concepts for data analysis.

---

## 🛠️ Technologies Used

- **Database:** MySQL 8.0
- **Language:** SQL
- **IDE:** MySQL Workbench

---

## 👩‍💻 Project Information

**Project Name:** Hospital Management System

**Project Type:** SQL Database Management Project

**Domain:** Healthcare / Hospital Administration

**Purpose:** Academic and Practical SQL Learning

---

### ⭐ Final Note

This project represents my practical learning and application of SQL concepts through a hospital-based database system.

**Built with MySQL | Designed for Learning | Focused on Database Management**
