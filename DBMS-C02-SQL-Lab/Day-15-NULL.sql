
-- DAY 15: USING IS NULL AND IS NOT NULL
-- Activity 15: Identifying incomplete student information

-- Select the database
USE college_db;

-- 1. Display students whose City is NULL
SELECT *
FROM students
WHERE City IS NULL;

-- 2. Display students whose City is NOT NULL
SELECT *
FROM students
WHERE City IS NOT NULL;

-- 3. Display registrations whose Score is NULL
SELECT *
FROM registrations
WHERE Score IS NULL;

-- 4. Display registrations whose Score is NOT NULL
SELECT *
FROM registrations
WHERE Score IS NOT NULL;

-- 5. Display students whose CGPA is NULL
SELECT *
FROM students
WHERE CGPA IS NULL;

-- VERIFICATION QUERIES

-- Check student city values
SELECT StudentID, StudentName, City
FROM students;

-- Check registration score values
SELECT RegistrationID, StudentID, Score
FROM registrations;

-- Check student CGPA values
SELECT StudentID, StudentName, CGPA
FROM students;

-- END OF DAY 15