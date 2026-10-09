-- G1
CREATE INDEX idx_student_city ON students(city);
EXPLAIN SELECT * FROM students WHERE city = 'Roorkee';

-- G2
CREATE VIEW student_marks AS 
SELECT s.name AS student_name, c.title AS course_title, e.marks 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
JOIN courses c ON e.course_id = c.course_id;

-- G3
SELECT * FROM student_marks WHERE marks > 80;

-- G4
DROP VIEW student_marks;
DROP INDEX idx_student_city ON students;

-- G5
START TRANSACTION;
UPDATE enrollments SET marks = 100 WHERE student_id = 101 AND course_id = 201;
ROLLBACK;

-- G6
START TRANSACTION;
UPDATE enrollments SET marks = 100 WHERE student_id = 101 AND course_id = 201;
COMMIT;