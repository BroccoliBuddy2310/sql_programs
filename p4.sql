SELECT s.StudentID, s.Name, d.DeptName 
FROM Student s 
INNER JOIN Department d 
ON s.DeptID = d.DeptID; 


SELECT s.StudentID, s.Name, d.DeptName 
FROM Student s 
LEFT JOIN Department d 
ON s.DeptID = d.DeptID; 


SELECT s.StudentID, s.Name, d.DeptName 
FROM Student s 
RIGHT JOIN Department d 
ON s.DeptID = d.DeptID; 


SELECT s.Name, c.CourseName 
FROM Student s 
JOIN Enrollment e ON s.StudentID = e.StudentID 
JOIN Course c ON e.CourseID = c.CourseID; 


SELECT s1.Name AS Student1, s2.Name AS Student2 
FROM Student s1 
JOIN Student s2 
ON s1.DeptID = s2.DeptID 
AND s1.StudentID <> s2.StudentID; 


SELECT s.Name, d.DeptName 
FROM Student s 
CROSS JOIN Department d; 