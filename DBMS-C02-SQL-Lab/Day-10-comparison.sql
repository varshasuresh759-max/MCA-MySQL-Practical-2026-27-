-- =========================================
-- DAY 10: COMPARISON OPERATORS
-- Database: college_db
-- =========================================

USE college_db;


-- 1. Display students whose CGPA is greater than 8.0

SELECT * FROM students
WHERE CGPA > 8.0;


-- 2. Display students whose CGPA is less than 6.0

SELECT * FROM students
WHERE CGPA < 6.0;


-- 3. Display students whose CGPA is equal to 8.5

SELECT * FROM students
WHERE CGPA = 8.5;


-- 4. Display students whose CGPA is not equal to 7.0

SELECT * FROM students
WHERE CGPA <> 7.0;


-- 5. Display students whose CGPA is greater than or equal to 7.0

SELECT * FROM students
WHERE CGPA >= 7.0;


-- 6. Display students whose CGPA is less than or equal to 6.5

SELECT * FROM students
WHERE CGPA <= 6.5;


-- 7. Display training programmes whose fees are greater than Rs. 5000

SELECT * FROM training_programs
WHERE Fee > 5000;


-- 8. Display registrations where the score is less than 50

SELECT * FROM registrations
WHERE Score < 50;


-- END OF DAY 10