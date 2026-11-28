CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    StudentName VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    Phone VARCHAR(20)
);

INSERT INTO Students
(StudentName, Age, Gender, Phone)
VALUES
('Nasrin Ahmed', 22, 'Female', '0611111111'),
('Ahmed Ali', 21, 'Male', '0611111112'),
('Amina Hassan', 20, 'Female', '0611111113'),
('Mohamed Omar', 23, 'Male', '0611111114'),
('Hodan Yusuf', 22, 'Female', '0611111115'),
('Abdi Jama', 24, 'Male', '0611111116'),
('Fatima Ali', 19, 'Female', '0611111117'),
('Hassan Ahmed', 21, 'Male', '0611111118'),
('Sahra Mohamed', 22, 'Female', '0611111119'),
('Yusuf Abdi', 23, 'Male', '0611111120'),
('Khadra Omar', 20, 'Female', '0611111121'),
('Ibrahim Hassan', 22, 'Male', '0611111122'),
('Maryan Ali', 21, 'Female', '0611111123'),
('Abdirahman Yusuf', 24, 'Male', '0611111124'),
('Fadumo Ahmed', 20, 'Female', '0611111125'),
('Omar Jama', 23, 'Male', '0611111126'),
('Nimco Hassan', 19, 'Female', '0611111127'),
('Abdullahi Mohamed', 22, 'Male', '0611111128'),
('Hani Ahmed', 21, 'Female', '0611111129'),
('Ismail Ali', 24, 'Male', '0611111130');

CREATE TABLE Grades (
    GradeID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT,
    Grade CHAR(1),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
);

INSERT INTO Grades (StudentID, Grade)
VALUES
(1, 'A'),
(2, 'B'),
(3, 'C'),
(4, 'A'),
(5, 'B'),
(6, 'C'),
(7, 'A'),
(8, 'B'),
(9, 'C'),
(10, 'A'),
(11, 'B'),
(12, 'C'),
(13, 'A'),
(14, 'B'),
(15, 'C'),
(16, 'A'),
(17, 'B'),
(18, 'C'),
(19, 'A'),
(20, 'B');

SELECT
    Students.StudentID,
    Students.StudentName,
    Students.Age,
    Students.Gender,
    Grades.Grade
FROM Students
INNER JOIN Grades
ON Students.StudentID = Grades.StudentID;


SELECT
    Students.StudentName,
    Grades.Grade
FROM Students
INNER JOIN Grades
ON Students.StudentID = Grades.StudentID;
