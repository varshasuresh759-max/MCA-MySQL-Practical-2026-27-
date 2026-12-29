
-- DAY 14: ANY OPERATOR WITH SUBQUERIES

-- Select the database
USE college_db;

-- 1. Display students whose CGPA is greater than
-- any student in the BCA department
SELECT *
FROM students
WHERE CGPA > ANY (
    SELECT CGPA
    FROM students
    WHERE Department = 'BCA'
);

-- 2. Display students whose CGPA is less than
-- any student in the MCA department
SELECT *
FROM students
WHERE CGPA < ANY (
    SELECT CGPA
    FROM students
    WHERE Department = 'MCA'
);

-- 3. Display registrations whose score is greater than
-- any score in ProgramID 1
SELECT *
FROM registrations
WHERE Score > ANY (
    SELECT Score
    FROM registrations
    WHERE ProgramID = 1
);

-- 4. Display registrations whose score is less than
-- any score in ProgramID 2
SELECT *
FROM registrations
WHERE Score < ANY (
    SELECT Score
    FROM registrations
    WHERE ProgramID = 2
);

-- 5. Display training programs whose fee is greater than
-- any fee of programs conducted by John Mathew
SELECT *
FROM training_programs
WHERE Fee > ANY (
    SELECT Fee
    FROM training_programs
    WHERE Trainer = 'John Mathew'
);

-- 6. Display training programs whose fee is less than
-- any program having a duration of 30 days
SELECT *
FROM training_programs
WHERE Fee < ANY (
    SELECT Fee
    FROM training_programs
    WHERE Duration = 30
);

-- 7. Display students whose CGPA is greater than
-- any student from the Computer Science department
SELECT *
FROM students
WHERE CGPA > ANY (
    SELECT CGPA
    FROM students
    WHERE Department = 'Computer Science'
);

-- 8. Display registrations whose score is greater than
-- any score obtained by students registered for ProgramID 3
SELECT *
FROM registrations
WHERE Score > ANY (
    SELECT Score
    FROM registrations
    WHERE ProgramID = 3
);

-- END OF DAY 14