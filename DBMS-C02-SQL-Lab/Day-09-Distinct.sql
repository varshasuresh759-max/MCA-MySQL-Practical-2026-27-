
-- =========================================
-- DAY 09: USING DISTINCT
-- Database: college_db
-- =========================================

USE college_db;


-- 1. Display different departments

SELECT DISTINCT Department
FROM students;


-- 2. Display different cities

SELECT DISTINCT City
FROM students;


-- 3. Display different registration statuses

SELECT DISTINCT Status
FROM registrations;


-- 4. Display different semesters

SELECT DISTINCT Semester
FROM students;


-- 5. Display unique combinations of Department and City

SELECT DISTINCT Department, City
FROM students;


-- 6. Display different training programmes
-- for which students have registered

SELECT DISTINCT tp.ProgramName
FROM training_programs tp
JOIN registrations r
ON tp.ProgramID = r.ProgramID;


-- END OF DAY 09