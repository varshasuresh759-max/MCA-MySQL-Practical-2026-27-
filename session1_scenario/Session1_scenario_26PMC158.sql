/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Session 1 Scenario
Topic        : Database Creation
Purpose      : Database Design and Implementation from a Scenario
Author       : Varsha Suresh
Date         : 06-12-2026
--------------------------------------------------
*/
#Step 1
-- Create the database
CREATE DATABASE citycare_db;
USE citycare_db;

#Step 2 & 3
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(50) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),
    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')) 
);

#Step 4
SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

#Step 5
INSERT INTO department (department_name, floor_number)
VALUES('Cardiology', 2),('Pediatrics', 3);

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES ('REG101', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@gmail.com', 1),
('REG102', 'Dr. Meera Nair', 'Pediatrician',
 'meera@gmail.com', 2);

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Rahul Menon', '2000-05-15', '9876543210', 'A+'),
('Anjali Thomas', '1998-08-20', '9876543211', 'O+');

INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id)
VALUES('2026-12-10', '10:00:00', 1, 1),
('2026-12-11', '11:30:00', 2, 2); 

#Step 6
#1
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES ('REG103', 'Dr. John Mathew', 'Surgeon','john@gmail.com', 999);
-- Reason of error: FOREIGN KEY constraint violation because Department ID 999 does not exist.

#2
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Kevin Joseph', '2001-04-10', '9876543212', 'C+');
-- Reason of error: CHECK constraint violation because C+ is not an allowed blood group.

#3
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('David Thomas', '1999-06-12', '9999999999', 'B+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Joseph Mathew', '2002-02-15', '9999999999', 'O-');
-- Reason of error: This should give an error because the phone number must be UNIQUE.

#4
INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES('REG104', 'Neurologist', 'neurologist@gmail.com', 1);
-- Reason of error: NOT NULL constraint violation beacuse doctor name cannot be empty or NULL.

