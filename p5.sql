SELECT MAX(Credits) AS Max_Credits 
FROM Course; 


SELECT MIN(Credits) AS Min_Credits 
FROM Course; 


SELECT AVG(Credits) AS Avg_Credits 
FROM Course;


SELECT COUNT(*) AS Total_Students 
FROM Student; 
SELECT DeptID, COUNT(*) AS Student_Count 
FROM Student 
GROUP BY DeptID; 


SELECT DISTINCT DeptID 
FROM Student; 

