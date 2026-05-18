-- > STUDENT INFORMATION MANAGEMENT SYSTEM < --

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS StudentDB;
USE StudentDB;

-- 2. Create Tables with Primary Keys and Foreign Keys
CREATE TABLE IF NOT EXISTS Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits INT NOT NULL
);

CREATE TABLE IF NOT EXISTS Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    dob DATE,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other'))
);

CREATE TABLE IF NOT EXISTS Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade VARCHAR(2) CHECK (grade IN ('A', 'B', 'C', 'D', 'F', 'Pending')),
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);

-- 3. INSERT Data (CREATE)
INSERT INTO Courses (course_name, credits) VALUES 
('Computer Science 101', 3),
('Data Structures', 4),
('Database Management', 3),
('Web Development', 3);

INSERT INTO Students (name, email, dob, gender) VALUES 
('Alice Smith', 'alice@example.com', '2001-05-14', 'Female'),
('Bob Johnson', 'bob@example.com', '2000-08-22', 'Male'),
('Charlie Brown', 'charlie@example.com', '2002-11-03', 'Male'),
('David Lee', 'david@example.com', '2001-02-18', 'Male');

INSERT INTO Enrollments (student_id, course_id, grade) VALUES 
(1, 1, 'A'),
(1, 3, 'B'),
(2, 2, 'C'),
(3, 4, 'A'),
(4, 1, 'Pending');

-- 4. READ Data (SELECT, Searching, Sorting, Filtering)

-- Basic Select
SELECT * FROM Students;
SELECT * FROM Courses;

-- Searching & Filtering: Find students in a specific course or with specific grades
SELECT s.name, c.course_name, e.grade 
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.grade = 'A';

-- Sorting: List students ordered by Date of Birth
SELECT * FROM Students 
ORDER BY dob DESC;

-- 5. UPDATE Data
-- Update a student's grade
UPDATE Enrollments
SET grade = 'B'
WHERE student_id = 4 AND course_id = 1;

-- 6. DELETE Data
-- Remove a student (Cascades to Enrollments automatically)
DELETE FROM Students 
WHERE student_id = 2;

-- 7. GENERATE REPORTS (Aggregate Functions & GROUP BY)

-- Total number of students enrolled in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY total_students DESC;

-- Detailed Grade Report with JOIN
SELECT 
    s.student_id, 
    s.name AS student_name, 
    c.course_name, 
    c.credits, 
    e.grade
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
ORDER BY s.name ASC;
