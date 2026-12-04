
USE college_db;

-- Disable safe update mode
SET SQL_SAFE_UPDATES = 0;


-- 1. INSERT DEPARTMENT

INSERT INTO department (department_name)
SELECT 'Science'
WHERE NOT EXISTS (
    SELECT 1 FROM department
    WHERE department_name = 'Science'
);

INSERT INTO department (department_name)
SELECT 'Arts'
WHERE NOT EXISTS (
    SELECT 1 FROM department
    WHERE department_name = 'Arts'
);


-- 2. INSERT STUDENTS

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Priya Sharma', 'priya@gmail.com', 19, '2026-06-15',
       (SELECT department_id FROM department
        WHERE department_name = 'Science' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'priya@gmail.com'
);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01',
       (SELECT department_id FROM department
        WHERE department_name = 'Arts' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'rahul@gmail.com'
);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Meera Joseph', 'meera@gmail.com', 20, '2026-07-10',
       (SELECT department_id FROM department
        WHERE department_name = 'Science' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'meera@gmail.com'
);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
SELECT 'Amit Singh', 'amit@gmail.com', 18, '2026-06-20',
       (SELECT department_id FROM department
        WHERE department_name = 'Science' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM student WHERE email = 'amit@gmail.com'
);


-- 3. INSERT COURSES

INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
SELECT 'BSc Computer Science', 'CS101', 3, 45000.00, 'Active'
WHERE NOT EXISTS (
    SELECT 1 FROM course WHERE course_code = 'CS101'
);

INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
SELECT 'BCom', 'CM101', 3, 30000.00, 'Active'
WHERE NOT EXISTS (
    SELECT 1 FROM course WHERE course_code = 'CM101'
);

INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
SELECT 'BA English', 'EN101', 3, 25000.00, 'Inactive'
WHERE NOT EXISTS (
    SELECT 1 FROM course WHERE course_code = 'EN101'
);


-- 4. CHECK INSERTED DATA

SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;


-- 5. UPDATE STUDENT

UPDATE student
SET department_id = (
    SELECT department_id FROM department
    WHERE department_name = 'Arts'
    LIMIT 1
)
WHERE student_name = 'Arun Kumar';


-- 6. INCREASE COURSE FEE BY 10%

UPDATE course
SET course_fee = course_fee * 1.10;


-- 7. DELETE STUDENT

DELETE FROM student
WHERE student_name = 'Amit Singh';


-- 8. DISPLAY STUDENTS FROM DEPARTMENT 3

SELECT *
FROM student
WHERE department_id = 3;


-- 9. DELETE SCIENCE DEPARTMENT ONLY IF NO STUDENTS ARE LINKED

DELETE FROM department
WHERE department_name = 'Science'
AND NOT EXISTS (
    SELECT 1
    FROM student
    WHERE student.department_id = department.department_id
);


-- 10. ADD PHONE_NUMBER COLUMN IF IT DOES NOT EXIST

SET @sql = IF(
    (SELECT COUNT(*)
     FROM information_schema.columns
     WHERE table_schema = DATABASE()
     AND table_name = 'student'
     AND column_name = 'phone_number') = 0,
    'ALTER TABLE student ADD phone_number VARCHAR(15)',
    'SELECT "phone_number already exists" AS message'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;


-- 11. MODIFY STUDENT_NAME

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);


-- 12. SELECT STUDENTS AGE ABOVE 20 AND DEPARTMENT 1

SELECT *
FROM student
WHERE age > 20
AND department_id = 1;


-- 13. DISPLAY EMAILS ENDING WITH GMAIL.COM

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';


-- 14. SORT STUDENTS BY ADMISSION DATE

SELECT *
FROM student
ORDER BY admission_date DESC;


-- 15. COUNT TOTAL STUDENTS

SELECT COUNT(*) AS total_students
FROM student;


-- 16. FIND AVERAGE AGE

SELECT AVG(age) AS average_age
FROM student;


-- 17. COUNT STUDENTS IN EACH DEPARTMENT

SELECT department_id,
       COUNT(*) AS total_students
FROM student
GROUP BY department_id;


-- 18. INNER JOIN STUDENT AND DEPARTMENT

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;


-- 19. DISPLAY FINAL TABLES

SELECT * FROM student;
SELECT * FROM department;
SELECT * FROM course;


-- Enable safe update mode
SET SQL_SAFE_UPDATES = 1;
