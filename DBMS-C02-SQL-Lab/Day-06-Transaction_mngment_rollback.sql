-- =========================================
-- DAY 06: TRANSACTION MANAGEMENT - ROLLBACK
-- Database: college_db
-- =========================================

USE college_db;

-- 1. Display the current fee of ProgramID 102

SELECT ProgramID, ProgramName, Fee
FROM training_programs
WHERE ProgramID = 102;


-- 2. Start a transaction

START TRANSACTION;


-- 3. Accidentally update the fee to an incorrect amount

UPDATE training_programs
SET Fee = 10000
WHERE ProgramID = 102;


-- 4. Display the modified fee

SELECT ProgramID, ProgramName, Fee
FROM training_programs
WHERE ProgramID = 102;


-- 5. Undo the incorrect change

ROLLBACK;


-- 6. Verify that the original fee is restored

SELECT ProgramID, ProgramName, Fee
FROM training_programs
WHERE ProgramID = 102;


-- 7. Perform another correct update

START TRANSACTION;

UPDATE training_programs
SET Fee = Fee + 500
WHERE ProgramID = 102;


-- 8. Permanently save the correct update

COMMIT;


-- 9. Verify the final fee

SELECT ProgramID, ProgramName, Fee
FROM training_programs
WHERE ProgramID = 102;


-- END OF DAY 06