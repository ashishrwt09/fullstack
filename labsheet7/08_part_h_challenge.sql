-- H1: Rank List
SELECT student_id, SUM(marks) AS total_marks,
       RANK() OVER (ORDER BY SUM(marks) DESC) AS rank_num,
       DENSE_RANK() OVER (ORDER BY SUM(marks) DESC) AS dense_rank_num
FROM enrollments
GROUP BY student_id;

-- H2: Grade Assignment
SELECT student_id, course_id, marks,
       CASE 
           WHEN marks >= 90 THEN 'A'
           WHEN marks >= 75 THEN 'B'
           WHEN marks >= 60 THEN 'C'
           ELSE 'D'
       END AS grade
FROM enrollments;

-- H3: Self Join for Same City
SELECT s1.name AS student1, s2.name AS student2, s1.city
FROM students s1
JOIN students s2 ON s1.city = s2.city AND s1.student_id < s2.student_id;

-- H4: Second Highest Marks
SELECT MAX(marks) AS second_highest_marks 
FROM enrollments 
WHERE marks < (SELECT MAX(marks) FROM enrollments);