USE UniversityDB

select s.FirstName,s.LastName,c.CourseName,g.Grade,f.FacultyName
from Students s
LEFT JOIN Grades g on s.StudentId =g.StudentID
LEFT JOIN Courses c on c.CourseID=g.CourseID
LEFT JOIn Faculties f on f.FacultyID=s.FacultyID
