# University Admission Management System

## Project Overview
The **University Admission Management System** is a database project designed to manage the complete university admission workflow. It stores and processes student information, applications, program selections, payments, admit cards, results, and final admissions.

This project demonstrates proper database design principles, ensuring data integrity and enforcing business rules through **triggers** and **stored procedures**.

---

## Features
- Student registration and application submission  
- Program selection and subject choice management  
- Payment tracking  
- Admit card generation  
- Result processing  
- Document submission handling  
- Finalizing student admissions  
- Trigger-based validation for business rules  
- Stored procedures for common operations  

---

## Database Schema

### Tables
- `Student`  
- `StudentResult`  
- `ApplicationForm_New`  
- `Program`  
- `Admin`  
- `AdmitCard`  
- `Payment`  
- `DocumentSubmission`  
- `Result`  
- `SubjectChoice_New`  
- `AdmittedStudent`  

### Relationships
- **Student → ApplicationForm_New:** One-to-Many  
- **Program → ApplicationForm_New:** One-to-Many  
- **ApplicationForm_New → SubjectChoice_New:** One-to-Many  
- **ApplicationForm_New → Result:** One-to-One  
- **ApplicationForm_New → Payment:** One-to-One  
- **Student → StudentResult:** One-to-One  
- **ApplicationForm_New → AdmitCard:** One-to-One  
- **ApplicationForm_New → DocumentSubmission:** One-to-Many  
- **Student → AdmittedStudent:** One-to-One  
- **Program → AdmittedStudent:** One-to-Many  

---

## Sample Queries

**Retrieve admitted students with their admit cards**
```sql
SELECT admittedstudent.ApplicantID, admittedstudent.StudentID
FROM admittedstudent
INNER JOIN admitcard
ON admittedstudent.ApplicantID = admitcard.ApplicantID;
