
-- DAY 17: USING OR OPERATOR
-- Activity 17: Identifying students who satisfy at least
-- one of multiple conditions

-- Select the database
USE college_db;

-- 1. Display students belonging to either MCA or MBA department
SELECT *
FROM students
WHERE Department = 'MCA'
OR Department = 'MBA';

-- 2. Display students from either Kottayam or Idukki
SELECT *
FROM students
WHERE City = 'Kottayam'
OR City = 'Idukki';

-- 3. Display students whose CGPA is greater than 8.5
-- OR whose semester is 4
SELECT *
FROM students
WHERE CGPA > 8.5
OR Semester = 4;

-- 4. Display registrations whose status is either
-- Registered or Completed
SELECT *
FROM registrations
WHERE Status = 'Registered'
OR Status = 'Completed';

-- VERIFICATION QUERIES

-- Verify MCA and MBA students
SELECT StudentName, Department
FROM students
WHERE Department IN ('MCA', 'MBA');

-- Verify students from Kottayam and Idukki
SELECT StudentName, City
FROM students
WHERE City IN ('Kottayam', 'Idukki');

-- Verify registrations
SELECT RegistrationID, Status
FROM registrations
WHERE Status IN ('Registered', 'Completed');

-- END OF DAY 17