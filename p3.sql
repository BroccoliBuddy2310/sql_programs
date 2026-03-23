ALTER TABLE Student 
ADD PhoneNo VARCHAR(15); 

ALTER TABLE Student 
MODIFY Email VARCHAR(100); 

ALTER TABLE Student 
DROP COLUMN PhoneNo; 

UPDATE Student 
SET Email = 'amit.patel@college.edu' 
WHERE StudentID = 101; 

UPDATE Student 
SET Semester = 4 
WHERE StudentID IN (101, 102);

DELETE FROM Student 
WHERE StudentID = 104; 

DELETE FROM Enrollment 
WHERE Semester = 1; 

DELETE FROM Course; 

