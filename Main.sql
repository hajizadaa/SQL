CREATE DATABASE UniversityDB
USE UniversityDB

CREATE TABLE Faculties(
FacultyID INT PRIMARY KEY IDENTITY(1,1),
FacultyName VARCHAR(100) NOT NULL,
DeanName VARCHAR(100)
);

CREATE TABLE Students(
StudentId INT PRIMARY KEY IDENTITY(1,1),
FirstName VARCHAR(50) NOT NULL,
LastName VARCHAR(50) NOT NULL,
FacultyID INT,
FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID),
EnrollmentYear INT
);

CREATE TABLE Courses(
CourseID INT PRIMARY KEY IDENTITY (1,1),
CourseName VARCHAR(100) NOT NULL,
Credits INT,
FacultyID INT,
FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Grades(
GradeID INT PRIMARY KEY IDENTITY(1,1),
StudentID INT,
FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
CourseID INT,
FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
Grade DECIMAL(4,2),
Semester VARCHAR(20)
);

INSERT INTO Faculties(FacultyName)
VALUES ('Kompüter Elmləri'),
('Riyaziyyat'),
('Fizika'),
('Kimya');

INSERT INTO Students(FirstName, LastName, FacultyID, EnrollmentYear)
VALUES ('Asif', 'Hacizade', 1, 2021),
('Orxan', 'Veliyev', 2, 2022),
('Veli', 'Abbasov', NULL, 2022),
('Kenan', 'Alimov', 3, 2023),
('Ramin', 'Valehov', 2, 2020),
('Emin', 'Ehmedli', 4, 2022);

INSERT INTO Courses (CourseName, Credits, FacultyID)
VALUES ('Diskret Riyaziyyat', 6, 2),
('Analiz', 4, 2),
('Informasiya Texnologiyalari', 3, 1),
('Molekulyar Kimya', 5, 4),
('Atom Fizikasi', 3, 3);

INSERT INTO Grades(StudentID, CourseID, Grade, Semester)
VALUES (1,1,85,'Yaz'),
(2,1,50,'Yaz'),
(3,1,42,'Qiş'),
(2,2,82,'Yaz'),
(4,3,75,'Qiş'),
(1,4,91,'Qiş'),
(2,3,58,'Yaz');