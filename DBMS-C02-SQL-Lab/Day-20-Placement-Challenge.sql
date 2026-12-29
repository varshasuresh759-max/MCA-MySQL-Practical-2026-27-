
-- DAY 20: CONSOLIDATED PLACEMENT OFFICER'S CHALLENGE
-- Scenario: College Student Training and Placement Management System

-- Select the database
USE college_db;


-- 1. Display all students belonging to MCA and MBA
SELECT *
FROM students
WHERE Department IN ('MCA', 'MBA');


-- 2. Identify students with CGPA above 8.0
SELECT *
FROM students
WHERE CGPA > 8.0;


-- 3. Identify students whose CGPA is higher than
-- every student in the BCA department
SELECT *
FROM students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM students
    WHERE Department = 'BCA'
);


-- 4. Display students from Kottayam, Idukki and Ernakulam
SELECT *
FROM students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- 5. Display students whose names start with 'A'
-- and whose CGPA is above 7.0
SELECT *
FROM students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;


-- 6. Display students whose CGPA is between 7.0 and 9.0,
-- excluding students from a specified city
SELECT *
FROM students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


-- 7. Identify students who have completed their training
-- and obtained scores above 75
SELECT *
FROM students
WHERE StudentID IN (
    SELECT StudentID
    FROM registrations
    WHERE Status = 'Completed'
    AND Score > 75
);


-- 8. Identify students who have not yet received
-- their training scores
SELECT *
FROM students
WHERE StudentID IN (
    SELECT StudentID
    FROM registrations
    WHERE Score IS NULL
);


-- 9. Calculate the training fee after applying
-- a 10% discount
SELECT
    ProgramID,
    ProgramName,
    Fee AS Original_Fee,
    Fee * 0.90 AS Discounted_Fee
FROM training_programs;


-- 10. Insert eligible students into ScholarshipStudents
-- using a subquery (CGPA >= 8.0)

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT
    StudentID,
    StudentName,
    Department,
    CGPA
FROM students
WHERE CGPA >= 8.0;


-- Verify scholarship records
SELECT *
FROM ScholarshipStudents;


-- 11. Update the status of selected registrations
-- Change Registered status to Completed for ProgramID 1

UPDATE registrations
SET Status = 'Completed'
WHERE ProgramID = 1
AND Status = 'Registered';


-- Verify updated registrations
SELECT *
FROM registrations
WHERE ProgramID = 1;


-- 12. Delete cancelled registrations

DELETE FROM registrations
WHERE Status = 'Cancelled';


-- Verify deleted registrations
SELECT *
FROM registrations;


-- 13. Demonstrate a transaction using COMMIT

START TRANSACTION;

-- Increase the fee of ProgramID 1 by 500
UPDATE training_programs
SET Fee = Fee + 500
WHERE ProgramID = 1;

-- Verify the updated fee
SELECT *
FROM training_programs
WHERE ProgramID = 1;

-- Permanently save the changes
COMMIT;

-- Verify committed changes
SELECT *
FROM training_programs
WHERE ProgramID = 1;


-- 14. Demonstrate a transaction using ROLLBACK

START TRANSACTION;

-- Modify the fee of ProgramID 2
UPDATE training_programs
SET Fee = Fee + 1000
WHERE ProgramID = 2;

-- Verify the modified fee
SELECT *
FROM training_programs
WHERE ProgramID = 2;

-- Undo the changes
ROLLBACK;

-- Verify that the original fee is restored
SELECT *
FROM training_programs
WHERE ProgramID = 2;


-- END OF DAY 20