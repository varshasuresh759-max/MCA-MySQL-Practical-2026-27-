-- =========================================
-- DAY 02: UPDATE EXISTING RECORDS
-- Database: college_db
-- =========================================

USE college_db;

-- 1. Change the city of student whose ID is 1

UPDATE students
SET City = 'Kochi'
WHERE StudentID = 1;

-- Verify
SELECT * FROM students
WHERE StudentID = 1;


-- 2. Update the CGPA of student whose ID is 2

UPDATE students
SET CGPA = 8.80
WHERE StudentID = 2;

-- Verify
SELECT * FROM students
WHERE StudentID = 2;


-- 3. Increase the fee of ProgramID 101 by 10%

UPDATE training_programs
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 101;

-- Verify
SELECT * FROM training_programs
WHERE ProgramID = 101;


-- 4. Change registration status from Registered to Completed
-- RegistrationID 1001

UPDATE registrations
SET Status = 'Completed'
WHERE RegistrationID = 1001;

-- Verify
SELECT * FROM registrations
WHERE RegistrationID = 1001;


-- 5. Update scores of students registered for ProgramID 102

UPDATE registrations
SET Score = 90
WHERE ProgramID = 102;

-- Verify
SELECT * FROM registrations
WHERE ProgramID = 102;


-- 6. Update status of all registrations for ProgramID 103

UPDATE registrations
SET Status = 'Completed'
WHERE ProgramID = 103;

-- Verify
SELECT * FROM registrations
WHERE ProgramID = 103;


-- END OF DAY 02