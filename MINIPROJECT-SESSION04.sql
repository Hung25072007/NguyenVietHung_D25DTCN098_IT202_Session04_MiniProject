CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    Description TEXT,
    TotalSessions INT CHECK (TotalSessions > 0),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    EnrollDate DATE DEFAULT (CURRENT_DATE),
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    MidScore DECIMAL(3,1) CHECK (MidScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(3,1) CHECK (FinalScore BETWEEN 0 AND 10),
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

INSERT INTO Student (FullName, BirthDate, Email) VALUES
('Nguyen Van A', '2000-01-01', 'a@gmail.com'),
('Tran Thi B', '2001-02-02', 'b@gmail.com'),
('Le Van C', '2002-03-03', 'c@gmail.com'),
('Pham Thi D', '2000-04-04', 'd@gmail.com'),
('Hoang Van E', '2001-05-05', 'e@gmail.com');

INSERT INTO Instructor (FullName, Email) VALUES
('GV A', 'gva@gmail.com'),
('GV B', 'gvb@gmail.com'),
('GV C', 'gvc@gmail.com'),
('GV D', 'gvd@gmail.com'),
('GV E', 'gve@gmail.com');

INSERT INTO Course (CourseName, Description, TotalSessions, InstructorID) VALUES
('SQL', 'Hoc SQL co ban', 20, 1),
('Java', 'Lap trinh Java', 25, 2),
('Python', 'Python co ban', 15, 3),
('Web', 'Lap trinh Web', 30, 4),
('AI', 'Tri tue nhan tao', 40, 5);

INSERT INTO Enrollment (StudentID, CourseID, EnrollDate) VALUES
(1,1,'2026-01-01'),
(1,2,'2026-01-02'),
(2,1,'2026-01-03'),
(3,3,'2026-01-04'),
(4,4,'2026-01-05');

INSERT INTO Result (StudentID, CourseID, MidScore, FinalScore) VALUES
(1,1,7.5,8.0),
(1,2,6.0,7.0),
(2,1,8.5,9.0),
(3,3,5.5,6.5),
(4,4,9.0,9.5);


UPDATE Student
SET Email = 'newemail@gmail.com'
WHERE StudentID = 1;

UPDATE Course
SET Description = 'SQL nang cao'
WHERE CourseID = 1;

UPDATE Result
SET FinalScore = 9.0
WHERE StudentID = 1 AND CourseID = 1;

DELETE FROM Enrollment
WHERE EnrollmentID = 5;

DELETE FROM Result
WHERE StudentID = 4 AND CourseID = 4;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;

