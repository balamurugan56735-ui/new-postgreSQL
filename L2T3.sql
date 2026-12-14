
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    department VARCHAR(50),
    marks INT
);
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(100),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);
INSERT INTO students
(student_name, department, marks)
VALUES
('Bala', 'Computer Science', 90),
('Ravi', 'Computer Science', 75),
('Kumar', 'Mechanical', 85),
('Arun', 'Electrical', 60),
('Priya', 'Computer Science', 95),
('Divya', 'Mechanical', 80),
('Mani', 'Electrical', 70),
('Siva', 'Computer Science', 88);
INSERT INTO courses
(student_id, course_name)
VALUES
(1, 'Python'),
(2, 'Java'),
(3, 'C++'),
(4, 'Python'),
(5, 'Java'),
(6, 'Python'),
(7, 'C++'),
(8, 'Java');
SELECT * FROM students;

SELECT * FROM courses;
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department = 'Computer Science';
CREATE INDEX idx_student_name
ON students(student_name);
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE student_name = 'Bala';
EXPLAIN ANALYZE
SELECT
    students.student_name,
    courses.course_name
FROM students
INNER JOIN courses
ON students.student_id = courses.student_id;
EXPLAIN ANALYZE
SELECT
    students.student_name,
    courses.course_name
FROM students
JOIN courses
ON students.student_id = courses.student_id;
EXPLAIN ANALYZE
SELECT
    department,
    AVG(marks)
FROM students
GROUP BY department;
