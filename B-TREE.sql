CREATE TABLE students_performance (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    department VARCHAR(50),
    marks INT
);
INSERT INTO students_performance
(student_name, age, department, marks)

SELECT
    'Student_' || generate_series,
    18 + (generate_series % 10),
    CASE
        WHEN generate_series % 4 = 0 THEN 'Computer Science'
        WHEN generate_series % 4 = 1 THEN 'Mechanical'
        WHEN generate_series % 4 = 2 THEN 'Electronics'
        ELSE 'Civil'
    END,
    40 + (generate_series % 61)

FROM generate_series(1, 1000000);
SELECT COUNT(*)
FROM students_performance;
EXPLAIN ANALYZE
SELECT *
FROM students_performance
WHERE department = 'Computer Science';
CREATE INDEX idx_student_department
ON students_performance
USING BTREE (department);
EXPLAIN ANALYZE
SELECT *
FROM students_performance
WHERE department = 'Computer Science';