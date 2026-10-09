-- F1
SELECT * FROM students 
WHERE age > (SELECT AVG(age) FROM students);

-- F2
SELECT DISTINCT s.* 
FROM students s 
JOIN enrollments e ON s.student_id = e.student_id 
WHERE e.marks = (SELECT MAX(marks) FROM enrollments);

-- F3
SELECT * FROM courses 
WHERE course_id IN (SELECT DISTINCT course_id FROM enrollments);

-- F4
SELECT student_id 
FROM enrollments 
GROUP BY student_id 
HAVING COUNT(course_id) > 2;

-- F5
SELECT dept_id 
FROM students 
WHERE dept_id IS NOT NULL 
GROUP BY dept_id 
ORDER BY COUNT(*) DESC LIMIT 1;

-- F6
SELECT e1.student_id, e1.course_id, e1.marks 
FROM enrollments e1 
WHERE e1.marks > (
    SELECT AVG(e2.marks) 
    FROM enrollments e2 
    WHERE e2.course_id = e1.course_id
);