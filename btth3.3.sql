DROP DATABASE edupro;

CREATE DATABASE edupro;
USE edupro;

-- tao bang teacher
CREATE TABLE Teacher(
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name  VARCHAR(255) NOT NULL 
);

-- tao bang course
CREATE TABLE Courses(
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(250) NOT NULL,
    teacher_id INT,
    price DECIMAL(10,2),
    FOREIGN KEY(teacher_id) REFERENCES Teacher(teacher_id)
);

-- tao bang student 
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(255) NOT NULL
);

-- tao bang enrollment
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester VARCHAR(50),
    score FLOAT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- chen du lieu mau
INSERT INTO Teacher (teacher_name) 
VALUES
	('Nguyễn Văn A'),
	('Trần Thị B'),
	('Lê Văn C');

INSERT INTO Courses (course_name, teacher_id, price) 
VALUES
('SQL Cơ Bản', 1, 100),
('SQL Nâng Cao', 1, 150),
('Python Cơ Bản', 2, 120),
('Data Analysis', 2, 200),
('Machine Learning', 3, 300);    

INSERT INTO Student (student_name) 
VALUES
('An'),
('Bình'),
('Cường'),
('Dũng'),
('Hà');

INSERT INTO Enrollment (student_id, course_id, semester, score) 
VALUES
(1, 1, '2024A', 6),
(1, 2, '2024A', 7),
(1, 3, '2024A', 8),
(2, 1, '2024A', 4),
(2, 2, '2024A', 5),
(3, 3, '2024A', 9),
(3, 4, '2024A', 8),
(3, 5, '2024A', 7),
(4, 1, '2024B', 3),
(4, 2, '2024B', 4),
(5, 4, '2024B', 6),
(5, 5, '2024B', 5);

-- thong ke xem moi giang vien phu trach bao nhieu khoa hoc
SELECT t.teacher_name , COUNT(c.course_id) AS 'Tong so khoa hoc'
FROM Teacher t
LEFT JOIN Courses c 
ON t.teacher_id = c.teacher_id
GROUP BY t.teacher_id, t.teacher_name;

-- tong doanh thu ma khoa hoc mang lai 
SELECT c.course_name, COUNT(e.enrollment_id) * c.price AS 'Tong so doanh thu'
FROM Courses c
LEFT JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.price;

-- tim sinh vien dang ki tu 3 khoa hoc tro len
SELECT s.student_name, e.semester, COUNT(e.course_id) AS 'Tong so khoa hoc'
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
GROUP BY s.student_id, s.student_name, e.semester
HAVING COUNT(e.course_id) >= 3;

-- diem trung binh cua sinh vien < 5.0
SELECT c.course_name, AVG(e.score) AS 'Diem trung binh'
FROM Courses c
JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.score) < 5;