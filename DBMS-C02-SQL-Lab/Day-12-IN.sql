
-- =========================================
-- DAY 12: USING IN
-- Database: college_db
-- =========================================

USE college_db;


-- 1. Display students belonging to MCA, MBA or BCA

SELECT * FROM students
WHERE Department IN ('MCA', 'MBA', 'BCA');


-- 2. Display students from Kottayam, Idukki or Ernakulam

SELECT * FROM students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- 3. Display registrations whose status
-- is Registered or Completed

SELECT * FROM registrations
WHERE Status IN ('Registered', 'Completed');


-- 4. Display training programmes conducted
-- by John Mathew or Anu Thomas

SELECT * FROM training_programs
WHERE Trainer IN ('John Mathew', 'Anu Thomas');


-- 5. Display students belonging to Semester 2, 3 or 4

SELECT * FROM students
WHERE Semester IN (2, 3, 4);


-- END OF DAY 12