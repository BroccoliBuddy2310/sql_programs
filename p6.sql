CREATE TABLE Department ( 
DeptID INT PRIMARY KEY, 
DeptName VARCHAR(50) NOT NULL 
);


CREATE TABLE Student ( 
StudentID INT PRIMARY KEY, 
Name VARCHAR(50) NOT NULL, 
DeptID INT, 
FOREIGN KEY (DeptID) REFERENCES Department(DeptID) 
); 


CREATE TABLE Course ( 
CourseID INT PRIMARY KEY, 
CourseName VARCHAR(100) NOT NULL, 
Credits INT NOT NULL 
); 


ALTER TABLE Student 
ADD CONSTRAINT uq_email UNIQUE (Email);


CREATE TABLE Enrollment ( 
EnrollID INT PRIMARY KEY, 
Semester INT CHECK (Semester >= 1 AND Semester <= 8) 
); 


CREATE TABLE Enrollment ( 
EnrollID INT PRIMARY KEY, 
StudentID INT, 
FOREIGN KEY (StudentID) REFERENCES Student(StudentID) 
ON DELETE CASCADE 
);

