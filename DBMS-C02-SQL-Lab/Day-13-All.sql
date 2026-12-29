
-- DAY 13: USING ALL WITH A SUBQUERY
-- Scenario: Identify students who performed better than every
-- student in a particular department or training programme.

-- Select the database
USE college_db;

-- 1. Display students whose CGPA is greater than ALL
-- the CGPAs of students belonging to a specified department
SELECT *
FROM students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM students
    WHERE Department = 'BCA'
);

-- 2. Display registrations whose score is greater than ALL
-- the scores obtained by students in a specified training programme
SELECT *
FROM registrations
WHERE Score > ALL (
    SELECT Score
    FROM registrations
    WHERE ProgramID = 1
);

-- 3. Display training programmes whose fees are greater than ALL
-- the fees of programmes conducted by a particular trainer
SELECT *
FROM training_programs
WHERE Fee > ALL (
    SELECT Fee
    FROM training_programs
    WHERE Trainer = 'John Mathew'
);

-- VERIFICATION QUERIES

-- Display students from BCA department
SELECT *
FROM students
WHERE Department = 'BCA';

-- Display registrations for ProgramID 1
SELECT *
FROM registrations
WHERE ProgramID = 1;

-- Display programmes conducted by John Mathew
SELECT *
FROM training_programs
WHERE Trainer = 'John Mathew';

-- END OF DAY 13