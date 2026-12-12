/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : TRUNCATE TABLE
Purpose      : Removing Records from Tables
Author       : Varsha Suresh
Date         : 12-12-2026
--------------------------------------------------
*/

USE college_db;

#Q13
CREATE TABLE department_copy AS
SELECT * FROM department;

SELECT * FROM department_copy;

INSERT INTO department_copy
(department_id, department_name, building)
VALUES
(101, 'Physics', 'Block E'),
(102, 'Chemistry', 'Block F'),
(103, 'Mathematics', 'Block G');

SELECT * FROM department_copy;

TRUNCATE TABLE department_copy;

SELECT COUNT(*) FROM department_copy;

-- Expected Output: 0


#Q14
-- TRUNCATE is generally faster than DELETE
-- when removing all records.

-- TRUNCATE does not support the WHERE clause,
-- whereas DELETE supports the WHERE clause.

-- TRUNCATE resets the AUTO_INCREMENT counter,
-- whereas DELETE does not.

-- TRUNCATE cannot be rolled back in MySQL.
-- DELETE can be rolled back before COMMIT
-- when using a transactional storage engine.


#Q15
TRUNCATE TABLE department;

-- Expected Error: 1701
-- Cannot truncate a table referenced in
-- a foreign key constraint.

-- Reason: department is referenced by
-- the student table through a FOREIGN KEY.

-- Solution: Back up the required data and delete
-- the dependent student records first.
-- Then delete the department records.
-- This maintains referential integrity.

-- To use TRUNCATE specifically, the referencing
-- FOREIGN KEY constraint must first be removed
-- and recreated after truncation.