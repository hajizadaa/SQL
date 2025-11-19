USE UniversityDB

SELECT S.FirstName, S.LastName, G.Grade, C.CourseName, F.FacultyName FROM Grades AS G
INNER JOIN Students AS S
ON S.StudentId = G.StudentID
INNER JOIN Courses AS C 
ON C.CourseID = G.CourseID
INNER JOIN Faculties AS F
ON C.FacultyID = F.FacultyID
