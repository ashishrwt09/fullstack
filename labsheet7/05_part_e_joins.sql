-- E1
SELECT s.name, d.dept_name 
FROM students s 
JOIN departments d ON s.dept_id = d.dept_id;

-- E2
SELECT s.name, d.dept_name 
FROM students s 
LEFT JOIN departments d ON s.dept_id = d.dept_id;

-- E3
SELECT d.dept_name, s.name 
FROM departments d 
LEFT JOIN students s ON d.dept_id = s.dept_id;

-- E4
SELECT s.name, c.title, e.marks 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
JOIN courses c ON e.course_id = c.course_id;

-- E5
SELECT s.name 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
JOIN courses c ON e.course_id = c.course_id 
WHERE c.title = 'Data Structures';

-- E6
SELECT s.name 
FROM students s 
LEFT JOIN enrollments e ON s.student_id = e.student_id 
WHERE e.course_id IS NULL;

-- E7
SELECT c.title, COUNT(e.student_id) AS enrolled_students 
FROM courses c 
LEFT JOIN enrollments e ON c.course_id = e.course_id 
GROUP BY c.course_id, c.title;

-- E8
SELECT d.dept_name, COUNT(s.student_id) AS total_students, AVG(s.age) AS avg_age 
FROM departments d 
LEFT JOIN students s ON d.dept_id = s.dept_id 
GROUP BY d.dept_id, d.dept_name;