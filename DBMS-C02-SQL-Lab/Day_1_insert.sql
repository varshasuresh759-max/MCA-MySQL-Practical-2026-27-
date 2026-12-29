-- Select the existing database
USE college_db;


-- =========================================================
-- 1. CREATE STUDENTS TABLE
-- =========================================================

CREATE TABLE IF NOT EXISTS students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(4,2),
    City VARCHAR(50)
);


-- =========================================================
-- 2. CREATE TRAINING PROGRAMS TABLE
-- =========================================================

CREATE TABLE IF NOT EXISTS training_programs (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration INT
);


-- =========================================================
-- 3. CREATE REGISTRATIONS TABLE
-- =========================================================

CREATE TABLE IF NOT EXISTS registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    ProgramID INT NOT NULL,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID)
        REFERENCES students(StudentID),

    FOREIGN KEY (ProgramID)
        REFERENCES training_programs(ProgramID)
);


-- =========================================================
-- 4. CREATE SCHOLARSHIP STUDENTS TABLE
-- =========================================================

CREATE TABLE IF NOT EXISTS scholarship_students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(4,2)
);


-- =========================================================
-- ACTIVITY 1: INSERT AT LEAST 10 STUDENTS
-- =========================================================

INSERT INTO students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(1, 'Adithye', 'Male', 'MCA', 2, 8.50, 'Kottayam'),
(2, 'Arun', 'Male', 'MCA', 2, 8.20, 'Ernakulam'),
(3, 'Anjali', 'Female', 'MCA', 2, 9.10, 'Idukki'),
(4, 'Meera', 'Female', 'MBA', 3, 8.00, 'Kottayam'),
(5, 'Rahul', 'Male', 'BCA', 4, 7.50, 'Pala'),
(6, 'Sneha', 'Female', 'BCA', 3, 8.70, 'Ernakulam'),
(7, 'Vishnu', 'Male', 'MCA', 2, 7.80, 'Idukki'),
(8, 'Nithya', 'Female', 'MBA', 4, 8.40, 'Thrissur'),
(9, 'Akhil', 'Male', 'BCA', 2, 6.90, 'Kottayam'),
(10, 'Diya', 'Female', 'MCA', 3, 9.00, 'Kochi');


-- =========================================================
-- ACTIVITY 2: INSERT AT LEAST 4 TRAINING PROGRAMS
-- =========================================================

INSERT INTO training_programs
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(101, 'Python Programming', 'John Mathew', 5000.00, 30),
(102, 'Java Programming', 'Anu Thomas', 6000.00, 45),
(103, 'Web Development', 'Rahul Kumar', 4500.00, 30),
(104, 'Data Science', 'John Mathew', 8000.00, 60);


-- =========================================================
-- ACTIVITY 3: INSERT AT LEAST 12 REGISTRATIONS
-- =========================================================

INSERT INTO registrations
(RegistrationID, StudentID, ProgramID,
 RegistrationDate, Status, Score)
VALUES
(1001, 1, 101, '2026-12-01', 'Registered', NULL),
(1002, 2, 102, '2026-12-02', 'Completed', 85),
(1003, 3, 103, '2026-12-03', 'Completed', 90),
(1004, 4, 104, '2026-12-04', 'Registered', NULL),
(1005, 5, 101, '2026-12-05', 'Cancelled', NULL),
(1006, 6, 102, '2026-12-06', 'Completed', 78),
(1007, 7, 103, '2026-12-07', 'Registered', NULL),
(1008, 8, 104, '2026-12-08', 'Completed', 88),
(1009, 9, 101, '2026-12-09', 'Cancelled', NULL),
(1010, 10, 102, '2026-12-10', 'Completed', 95),
(1011, 1, 103, '2026-12-11', 'Registered', NULL),
(1012, 2, 104, '2026-12-12', 'Completed', 82);


-- =========================================================
-- VERIFICATION: DISPLAY ALL TABLE RECORDS
-- =========================================================

SELECT * FROM students;

SELECT * FROM training_programs;

SELECT * FROM registrations;

SELECT * FROM scholarship_students;


-- =========================================================
-- VERIFICATION: COUNT TOTAL RECORDS
-- =========================================================

SELECT COUNT(*) AS TotalStudents
FROM students;

SELECT COUNT(*) AS TotalTrainingPrograms
FROM training_programs;

SELECT COUNT(*) AS TotalRegistrations
FROM registrations;

-- END OF DAY 01