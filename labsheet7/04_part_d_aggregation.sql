-- D1
SELECT COUNT(*) AS total_students FROM students;

-- D2
SELECT AVG(marks) AS avg_marks, MIN(marks) AS min_marks, MAX(marks) AS max_marks FROM enrollments;

-- D3
SELECT city, COUNT(*) AS student_count FROM students GROUP BY city;

-- D4
SELECT course_id, AVG(marks) AS avg_marks FROM enrollments GROUP BY course_id;

-- D5
SELECT city, COUNT(*) FROM students GROUP BY city HAVING COUNT(*) > 1;

-- D6
SELECT dept_id, SUM(credits) AS total_credits FROM courses GROUP BY dept_id;

-- D7
SELECT UPPER(name) AS upper_name, LENGTH(name) AS name_length FROM students;