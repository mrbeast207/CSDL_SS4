CREATE DATABASE gk;
USE gk;
CREATE TABLE Student(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(80) NOT NULL,
    ngaysinh DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Course(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(80) NOT NULL,
    description TEXT,
    quantity_course INT CHECK(quantity_course > 0),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);
CREATE TABLE Enrollment(
    student_id INT,
    course_id INT,
    register_date DATE,

    PRIMARY KEY(student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
CREATE TABLE Score(
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score DECIMAL(4,2) CHECK  (final_score >= 0 AND final_score <= 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id)
	REFERENCES Enrollment(student_id, course_id)
);
INSERT INTO Student (fullname, ngaysinh, email) VALUES
('Nguyễn Văn A', '2002-03-15', 'vana@gmail.com'),
('Trần Thị B', '2001-07-22', 'thib@gmail.com'),
('Lê Văn C', '2000-11-05', 'vanc@gmail.com'),
('Phạm Thị D', '2002-01-30', 'thid@gmail.com'),
('Hoàng Văn E', '2001-09-18', 'vane@gmail.com');
INSERT INTO Teacher (full_name, email) VALUES
('Nguyễn Văn GV1', 'gv1@gmail.com'),
('Trần Thị GV2', 'gv2@gmail.com'),
('Lê Văn GV3', 'gv3@gmail.com'),
('Phạm Thị GV4', 'gv4@gmail.com'),
('Hoàng Văn GV5', 'gv5@gmail.com');
INSERT INTO Course (course_name, description, quantity_course, teacher_id) VALUES
('SQL Cơ Bản', 'Học SQL từ đầu', 20, 1),
('Java Cơ Bản', 'Lập trình Java', 25, 2),
('Web HTML CSS', 'Thiết kế web', 15, 3),
('Python Cơ Bản', 'Lập trình Python', 30, 4),
('Cấu trúc dữ liệu', 'DSA', 40, 5);
INSERT INTO Enrollment (student_id, course_id, register_date) VALUES
(1, 1, '2026-04-01'),
(1, 2, '2026-04-02'),
(2, 1, '2026-04-03'),
(3, 3, '2026-04-04'),
(4, 4, '2026-04-05'),
(5, 5, '2026-04-06');
INSERT INTO Score (student_id, course_id, midterm_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.5, 7.0),
(2, 1, 8.0, 9.0),
(3, 3, 5.5, 6.0),
(4, 4, 9.0, 9.5),
(5, 5, 7.0, 7.5);
UPDATE Student
SET email = 'dathaydoi@gmail.com'
WHERE student_id = 1;
UPDATE Course
SET description = 'da thay doi'
WHERE course_id = 3;
UPDATE Score
SET final_score = 5.4	
WHERE student_id = 4 AND course_id = 4;
DELETE FROM Score
WHERE student_id = 5 AND course_id = 5;
DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 5;

