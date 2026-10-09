-- C1
SELECT * FROM students;

-- C2
SELECT name, city FROM students;

-- C3
SELECT * FROM students WHERE city = 'Roorkee';

-- C4
SELECT * FROM students WHERE age BETWEEN 20 AND 22;

-- C5
SELECT * FROM students WHERE city IN ('Roorkee', 'Dehradun');

-- C6
SELECT * FROM students WHERE name LIKE 'A%';

-- C7
SELECT * FROM students WHERE dept_id IS NULL;

-- C8
SELECT DISTINCT city FROM students;

-- C9
SELECT * FROM students ORDER BY age DESC, name ASC;

-- C10
SELECT * FROM students ORDER BY age DESC LIMIT 3;

-- C11
SELECT name AS "Student Name", age AS "Age" FROM students;