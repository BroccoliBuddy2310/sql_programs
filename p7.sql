CREATE VIEW Student_View AS 
SELECT StudentID, Name, Email 
FROM Student; 


CREATE VIEW Student_Department_View AS 
SELECT s.StudentID, s.Name, d.DeptName 
FROM Student s 
JOIN Department d 
ON s.DeptID = d.DeptID;


CREATE VIEW Student_Course_View AS 
SELECT s.Name, c.CourseName, e.Semester 
FROM Student s 
JOIN Enrollment e ON s.StudentID = e.StudentID 
JOIN Course c ON e.CourseID = c.CourseID; 


CREATE VIEW CS_Students_View AS 
SELECT s.StudentID, s.Name 
FROM Student s 
JOIN Department d 
ON s.DeptID = d.DeptID 
WHERE d.DeptName = 'Computer Science'; 


SELECT * FROM Student_Department_View;


DROP VIEW CS_Students_View; 