USE UniversityDB

SELECT s.FirstName, s.LastName, c.CourseName, g.Grade
FROM Grades AS g 
INNER JOIN Students AS s
ON g.StudentID = s.StudentId
INNER JOIN Courses AS c
ON g.CourseID = c.CourseID
WHERE g.Grade > 80 
ORDER BY g.Grade DESC
