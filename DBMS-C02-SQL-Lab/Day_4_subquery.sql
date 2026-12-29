-- =========================================
-- DAY 04: INSERT USING SUBQUERY
-- Database: college_db
-- =========================================

USE college_db;


-- 1. Insert students whose CGPA is 8.0 or above
-- into ScholarshipStudents table

INSERT INTO scholarship_students
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM students
WHERE CGPA >= 8.0;


-- 2. Display all scholarship students

SELECT * FROM scholarship_students;


-- 3. Update the CGPA of student ID 5
-- so that the student becomes eligible

UPDATE students
SET CGPA = 8.20
WHERE StudentID = 5;


-- Verify updated student

SELECT * FROM students
WHERE StudentID = 5;


-- 4. Insert newly eligible students
-- who are not already present in ScholarshipStudents

INSERT INTO scholarship_students
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM students
WHERE CGPA >= 8.0
AND StudentID NOT IN
(
    SELECT StudentID
    FROM scholarship_students
);

-- 5. Display final scholarship student records

SELECT * FROM scholarship_students;

-- END OF DAY 04