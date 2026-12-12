/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : ALTER TABLE
Purpose      : Modifying Existing Tables
Author       : Varsha Suresh
Date         : 12-12-2026
--------------------------------------------------
*/

USE college_db;

#Q6
ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;


#Q7
ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20) AFTER email;

DESCRIBE student;


#Q8
ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;


#Q9
ALTER TABLE student
ADD CONSTRAINT chk_age_max CHECK (age <= 60);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('David Thomas', 'david@gmail.com', 65, '2026-06-15', 1);

-- Expected Error: 3819
-- Reason: CHECK constraint chk_age_max is violated
-- because the age is greater than 60.


#Q10
-- Adding building again because it was dropped
-- in the previous follow-up exercise.

ALTER TABLE department
ADD COLUMN building VARCHAR(50);

ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';

INSERT INTO department
(department_name)
VALUES
('Management');

SELECT * FROM department;

-- The building of Management will be Main Block.


#Q11
ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;


#Q12
ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;