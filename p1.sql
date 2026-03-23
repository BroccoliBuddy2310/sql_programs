/* Create Database */

CREATE DATABASE CollegeDB;
USE CollegeDB;

/* Create Tables */

CREATE TABLE Student(
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    DOB Date,
    DeptID INT
);


CREATE TABLE Department(
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);


CREATE TABLE Course(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT,
    DeptID INT,
    FOREIGN KEY(DeptID) REFERENCES Department(DeptID)
);


CREATE TABLE Enrollment(
    EnrollID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Semester INT,
    FOREIGN KEY(StudentID) REFERENCES Student(StudentID)
    FOREIGN KEY(CourseID) REFERENCES Course(CourseID)
);


/* Insert Data */

INSERT INTO Department(DeptID, DeptName) VALUES
(1, 'Computer Science')
(2, 'Data Science')
(3, 'Information Technology')

INSERT INTO Student (StudentID, Name, Email, DOB, DeptID) VALUES 
(101, 'Amit Patel', 'amit.patel@gmail.com', '2002-05-10', 1), 
(102, 'Riya Shah', 'riya.shah@gmail.com', '2001-08-15', 2), 
(103, 'Karan Mehta', 'karan.mehta@gmail.com', '2002-01-22', 1), 
(104, 'Neha Joshi', 'neha.joshi@gmail.com', '2001-11-30', 3); 

INSERT INTO Course (CourseID, CourseName, Credits, DeptID) VALUES 
(201, 'Database Management Systems', 4, 1), 
(202, 'Machine Learning', 5, 2), 
(203, 'Operating Systems', 4, 3), 
(204, 'Data Structures', 4, 1); 

INSERT INTO Enrollment (EnrollID, StudentID, CourseID, Semester) VALUES 
(1, 101, 201, 3), 
(2, 101, 204, 3), 
(3, 102, 202, 3), 
(4, 103, 201, 3), 
(5, 104, 203, 3); 

