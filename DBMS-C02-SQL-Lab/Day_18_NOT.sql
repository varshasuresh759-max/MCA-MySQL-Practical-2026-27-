
-- DAY 18: USING NOT OPERATOR
-- Activity 18: Excluding certain categories of students
-- and registrations

-- Select the database
USE college_db;

-- 1. Display all students who do NOT belong to the MCA department
SELECT *
FROM students
WHERE NOT Department = 'MCA';

-- 2. Display registrations whose status is NOT Cancelled
SELECT *
FROM registrations
WHERE NOT Status = 'Cancelled';

-- 3. Display students whose CGPA is NOT between 6.0 and 8.0
SELECT *
FROM students
WHERE NOT CGPA BETWEEN 6.0 AND 8.0;

-- 4. Display students who are NOT from Kottayam or Idukki
SELECT *
FROM students
WHERE NOT City IN ('Kottayam', 'Idukki');

-- 5. Display training programmes whose fees are NOT
-- between 3000 and 8000
SELECT *
FROM training_programs
WHERE NOT Fee BETWEEN 3000 AND 8000;

-- VERIFICATION QUERIES

-- Verify students who are not from MCA
SELECT StudentName, Department
FROM students
WHERE Department <> 'MCA';

-- Verify registrations that are not cancelled
SELECT RegistrationID, Status
FROM registrations
WHERE Status <> 'Cancelled';

-- Verify training programme fees
SELECT ProgramName, Fee
FROM training_programs
WHERE Fee NOT BETWEEN 3000 AND 8000;

-- END OF DAY 18