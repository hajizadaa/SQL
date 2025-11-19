USE UniversityDB

SELECT S.FirstName, S.LastName, C.CourseName, F.FacultyName, G.Grade FROM Students AS S
LEFT JOIN Grades AS G ON S.StudentId = G.StudentID
INNER JOIN Courses AS C ON G.CourseID = C.CourseID
INNER JOIN Faculties AS F ON C.FacultyID = F.FacultyID