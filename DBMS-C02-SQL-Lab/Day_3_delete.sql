-- =========================================
-- DAY 03: DELETING EXISTING RECORDS
-- Database: college_db
-- =========================================

USE college_db;


-- 1. Delete a registration using RegistrationID

DELETE FROM registrations
WHERE RegistrationID = 1011;

-- Verify deletion
SELECT * FROM registrations
WHERE RegistrationID = 1011;


-- 2. Delete all cancelled registrations

DELETE FROM registrations
WHERE Status = 'Cancelled';

-- Verify deletion
SELECT * FROM registrations
WHERE Status = 'Cancelled';


-- 3. Delete registrations belonging to ProgramID 104

DELETE FROM registrations
WHERE ProgramID = 104;

-- Verify deletion
SELECT * FROM registrations
WHERE ProgramID = 104;


-- 4. Verify remaining registration records

SELECT * FROM registrations;


-- 5. Attempt to delete a student who has an associated registration

DELETE FROM students
WHERE StudentID = 1;

-- Check whether the student still exists
SELECT * FROM students
WHERE StudentID = 1;


-- END OF DAY 03