CREATE DATABASE EDU_PRO;
USE EDU_PRO;

CREATE TABLE Teachers(
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL CHECK(salary > 0)
);

CREATE TABLE Courses(
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL CHECK(credits > 0),
    tuition_fee DECIMAL(15, 2) NOT NULL CHECK(tuition_fee > 0),
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

CREATE TABLE Students(
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL, 
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other')
);

CREATE TABLE Enrollments(
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT, 
    enrollment_date DATE NOT NULL,
    score DECIMAL(3, 2) CHECK(score > 0),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Teachers(full_name, salary)
VALUES
('Nguyễn Văn A', 15000000),
('Trần Thị B', 18000000),
('Lê Thị C', 20000000);

INSERT INTO Courses(course_name, credits, tuition_fee, teacher_id) 
VALUES
('Lập trình web', 3, 500, 1),
('Advanced IT', 4, 700, 1),
('Math', 3, 400, 2),
('Physics', 3, 450, 2),
('English', 2, 300, 3),
('Self Study Course', 2, 200, NULL); 

INSERT INTO Students(student_name, date_of_birth, gender)
VALUES
('student1', '2006-03-01', 'Male'),
('student2', '2006-04-01', 'Female'),
('student3', '2006-05-01', 'Male'),
('student4', '2005-06-01', 'Male'),
('student5', '2006-07-01', 'Female'),
('student6', '2006-08-01', 'Male'),
('student7', '2005-09-01', 'Female'),
('student8', '2005-10-01', 'Female'),
('student9', '2006-11-01', 'Male'),
('student10', '2006-12-01', 'Male');


INSERT INTO Enrollments(student_id, course_id, enrollment_date, score) 
VALUES
(1,1,'2024-01-01',8.5),
(2,1,'2024-01-01',7.0),
(3,2,'2024-01-02',9.0),
(4,2,'2024-01-02',6.5),
(5,3,'2024-01-03',8.0),
(6,3,'2024-01-03',7.5),
(7,4,'2024-01-04',NULL), 
(8,4,'2024-01-04',NULL), 
(9,5,'2024-01-05',9.0),
(10,5,'2024-01-05',8.5),
(1,2,'2024-01-06',7.5),
(2,3,'2024-01-06',6.0),
(3,4,'2024-01-07',8.0),
(4,5,'2024-01-07',7.0),
(5,1,'2024-01-08',9.5);

UPDATE Teachers
SET salary = salary * 1.1
WHERE teacher_id IN (
	SELECT teacher_id 
    FROM Courses
    WHERE course_name LIKE '%IT%'
);

-- 1
SELECT t.full_name, COUNT(c.course_id)
FROM Teachers t 
INNER JOIN Courses c ON t.teacher_id = c.teacher_id
GROUP BY t.full_name;

-- 2
SELECT c.course_id, c.course_name, COUNT(e.student_id) * c.tuition_fee AS total_revenue
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.tuition_fee;

-- 3
SELECT s.student_id, s.student_name, COUNT(e.course_id) total_courses
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING total_courses >= 3;

-- 4
SELECT c.course_id, c.course_name, AVG(e.score) Average_score
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING Average_score < 5.0;
