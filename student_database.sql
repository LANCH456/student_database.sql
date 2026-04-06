-- Student Database Management System
-- Created by Lanchana B V

-- Create Database
CREATE DATABASE student_db;
USE student_db;

-- Create Student Table
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT,
    marks FLOAT,
    grade CHAR(1)
);

-- Insert Records
INSERT INTO students (name, age, marks, grade) VALUES ('Rahul', 20, 85.5, 'A');
INSERT INTO students (name, age, marks, grade) VALUES ('Priya', 21, 72.0, 'B');
INSERT INTO students (name, age, marks, grade) VALUES ('Anjali', 19, 91.0, 'A');
INSERT INTO students (name, age, marks, grade) VALUES ('Ravi', 22, 55.5, 'C');
INSERT INTO students (name, age, marks, grade) VALUES ('Sneha', 20, 43.0, 'F');

-- Display All Students
SELECT * FROM students;

-- Search Student by ID
SELECT * FROM students WHERE id = 1;

-- Search Student by Name
SELECT * FROM students WHERE name = 'Priya';

-- Update Student Marks
UPDATE students SET marks = 78.0, grade = 'B' WHERE id = 4;

-- Delete Student
DELETE FROM students WHERE id = 5;

-- Sort by Marks (Highest to Lowest)
SELECT * FROM students ORDER BY marks DESC;

-- Filter Passed Students (marks >= 50)
SELECT * FROM students WHERE marks >= 50;

-- Filter Failed Students (marks < 50)
SELECT * FROM students WHERE marks < 50;

-- Count Total Students
SELECT COUNT(*) AS total_students FROM students;

-- Average Marks
SELECT AVG(marks) AS average_marks FROM students;

-- Highest Marks
SELECT name, MAX(marks) AS highest_marks FROM students;

-- Lowest Marks
SELECT name, MIN(marks) AS lowest_marks FROM students;
