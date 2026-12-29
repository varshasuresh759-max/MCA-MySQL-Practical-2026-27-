
-- =========================================
-- DAY 08: ARITHMETIC OPERATORS
-- Database: college_db
-- =========================================

USE college_db;


-- 1. Programme fee with additional Rs. 500 charge

SELECT ProgramName, Fee,
       Fee + 500 AS Fee_With_Charge
FROM training_programs;


-- 2. Programme fee after 10% increase

SELECT ProgramName, Fee,
       Fee * 1.10 AS Increased_Fee
FROM training_programs;


-- 3. Programme fee after 15% discount

SELECT ProgramName, Fee,
       Fee - (Fee * 0.15) AS Discounted_Fee
FROM training_programs;


-- 4. CGPA multiplied by 10

SELECT StudentName, CGPA,
       CGPA * 10 AS Percentage_Equivalent
FROM students;


-- 5. CGPA and difference from 8.0

SELECT StudentName, CGPA,
       CGPA - 8.0 AS CGPA_Difference
FROM students;


-- 6. Registration score increased by 5 bonus marks

SELECT RegistrationID, Score,
       Score + 5 AS Bonus_Score
FROM registrations;


-- 7. Remaining fee after deducting Rs. 1000 advance

SELECT ProgramName, Fee,
       Fee - 1000 AS Remaining_Fee
FROM training_programs;


-- END OF DAY 08