-- =========================================
-- DAY 05: TRANSACTION MANAGEMENT - COMMIT
-- Database: college_db
-- =========================================

USE college_db;

-- 1. Display the existing fee of ProgramID 101

SELECT ProgramID, ProgramName, Fee
FROM training_programs
WHERE ProgramID = 101;


-- 2. Start a transaction

START TRANSACTION;


-- 3. Increase the programme fee by Rs. 500

UPDATE training_programs
SET Fee = Fee + 500
WHERE ProgramID = 101;


-- 4. Verify the updated fee

SELECT ProgramID, ProgramName, Fee
FROM training_programs
WHERE ProgramID = 101;


-- 5. Permanently save the change

COMMIT;


-- 6. Verify the committed fee

SELECT ProgramID, ProgramName, Fee
FROM training_programs
WHERE ProgramID = 101;


-- END OF DAY 05