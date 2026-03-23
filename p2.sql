CREATE TABLE Department ( 
    DeptID INT PRIMARY KEY, 
    DeptName VARCHAR(50) NOT NULL 
);

CREATE TABLE Student ( 
    StudentID INT PRIMARY KEY, 
    Name VARCHAR(50) NOT NULL, 
    Email VARCHAR(50) NOT NULL, 
    DOB DATE NOT NULL, 
    DeptID INT, 
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID) 
);

CREATE TABLE Course ( 
    CourseID INT PRIMARY KEY, 
    CourseName VARCHAR(100) NOT NULL, 
    Credits INT NOT NULL, 
    DeptID INT, 
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID) 
);

CREATE TABLE Enrollment ( 
    EnrollID INT PRIMARY KEY, 
    StudentID INT NOT NULL, 
    CourseID INT NOT NULL, 
    Semester INT NOT NULL, 
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID), 
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID) 
);
