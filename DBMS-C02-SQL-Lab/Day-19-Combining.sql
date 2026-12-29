
-- DAY 19: COMBINING LOGICAL OPERATORS
-- Activity 19: Combining AND, OR, NOT and comparison operators

-- Select the database
USE college_db;

-- 1. Display MCA students whose CGPA is greater than 8.0
-- AND who are in Semester 2 or Semester 4
SELECT *
FROM students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);

-- 2. Display students who belong to MCA or MBA
-- AND have a CGPA greater than 7.5
SELECT *
FROM students
WHERE (Department = 'MCA' OR Department = 'MBA')
AND CGPA > 7.5;

-- 3. Display registrations that are either Completed
-- with a score greater than 70 OR Registered
-- with a score greater than 80
SELECT *
FROM registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);

-- 4. Display students who are NOT from Kottayam
-- AND have a CGPA greater than 7.0
SELECT *
FROM students
WHERE NOT City = 'Kottayam'
AND CGPA > 7.0;

-- 5. Display students whose CGPA is between 7.0 and 9.0
-- AND who belong to either MCA or MBA
SELECT *
FROM students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'MCA' OR Department = 'MBA');

-- VERIFICATION QUERIES

-- Verify MCA students in Semester 2 or 4
SELECT StudentName, Department, Semester, CGPA
FROM students
WHERE Department = 'MCA'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);

-- Verify completed and registered students with scores
SELECT RegistrationID, Status, Score
FROM registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);

-- END OF DAY 19