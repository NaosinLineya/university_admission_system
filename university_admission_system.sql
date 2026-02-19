-- Database: university_admission_system

-- Step 1: Create Database
CREATE DATABASE university_admission_system;

-- Step 2: Use Database
USE university_admission_system;

-- 1. Student Table
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_birth DATE,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255),
    national_id VARCHAR(30),
    high_school_name VARCHAR(100),
    high_school_gpa DECIMAL(3,2)
);

-- 2. ApplicationForm Table
CREATE TABLE ApplicationForm (
    application_id INT PRIMARY KEY,
    student_id INT,
    program_id INT,
    application_date DATE,
    status VARCHAR(30),
    remarks VARCHAR(255)
);

-- 3. Payment Table
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    application_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    payment_method VARCHAR(50),
    transaction_id VARCHAR(50),
    status VARCHAR(30)
);

-- 4. AdmitCard Table
CREATE TABLE AdmitCard (
    admit_id INT PRIMARY KEY,
    application_id INT,
    exam_center VARCHAR(100),
    exam_date DATE,
    seat_number VARCHAR(20),
    issued_date DATE
);

-- 5. Result Table
CREATE TABLE Result (
    result_id INT PRIMARY KEY,
    application_id INT,
    exam_score DECIMAL(5,2),
    interview_score DECIMAL(5,2),
    total_score DECIMAL(6,2),
    result_status VARCHAR(30),
    remarks VARCHAR(255)
);

-- 6. Program Table
CREATE TABLE Program (
    program_id INT PRIMARY KEY,
    program_name VARCHAR(100),
    faculty VARCHAR(100),
    duration_years INT,
    available_seats INT
);

-- 7. SubjectChoice Table
CREATE TABLE SubjectChoice (
    choice_id INT PRIMARY KEY,
    application_id INT,
    first_choice_program_id INT,
    second_choice_program_id INT,
    third_choice_program_id INT
);

-- 8. DocumentSubmission Table
CREATE TABLE DocumentSubmission (
    submission_id INT PRIMARY KEY,
    application_id INT,
    document_type VARCHAR(100),
    file_path VARCHAR(255),
    submission_date DATE
);

-- 9. AdmittedStudent Table
CREATE TABLE AdmittedStudent (
    admission_id INT PRIMARY KEY,
    student_id INT,
    program_id INT,
    admission_date DATE,
    roll_number VARCHAR(20),
    status VARCHAR(30)
);

-- 10. Admin Table
CREATE TABLE Admin (
    admin_id INT PRIMARY KEY,
    username VARCHAR(50),
    password VARCHAR(255),
    email VARCHAR(100),
    role VARCHAR(30)
);
