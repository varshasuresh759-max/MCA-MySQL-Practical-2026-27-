
-- DAY 16: USING AND OPERATOR
-- Activity 16: Shortlisting students using multiple conditions

-- Select the database
USE college_db;

-- 1. Display students whose CGPA is greater than 7.5
-- AND whose department is MCA
SELECT *
FROM students
WHERE CGPA > 7.5
AND Department = 'MCA';

-- 2. Display students whose CGPA is greater than 8.0
-- AND who belong to Semester 2
SELECT *
FROM students
WHERE CGPA > 8.0
AND Semester = 2;

-- 3. Display students from Kottayam
-- AND whose CGPA is greater than 7.0
SELECT *
FROM students
WHERE City = 'Kottayam'
AND CGPA > 7.0;

-- 4. Display registrations whose status is Completed
-- AND whose score is greater than 70
SELECT *
FROM registrations
WHERE Status = 'Completed'
AND Score > 70;

-- VERIFICATION QUERIES

-- Verify MCA students with CGPA greater than 7.5
SELECT StudentName, Department, CGPA
FROM students
WHERE Department = 'MCA'
AND CGPA > 7.5;

-- Verify completed registrations with score greater than 70
SELECT RegistrationID, Status, Score
FROM registrations
WHERE Status = 'Completed'
AND Score > 70;

-- END OF DAY 16