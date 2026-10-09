-- B1: Insert new student
INSERT INTO students VALUES (109, 'Neha', 20, 'Roorkee', 1);

-- B2: Insert without city
INSERT INTO students (student_id, name, age, dept_id) VALUES (110, 'Rahul', 21, 2);

-- B3: Update city of student 105
UPDATE students SET city = 'Roorkee' WHERE student_id = 105;

-- B4: Increase marks by 5 for course 203
UPDATE enrollments SET marks = marks + 5 WHERE course_id = 203;

-- B5: Delete student 109 and 110
DELETE FROM students WHERE student_id IN (109, 110);

-- B6: Age < 17 test (Will throw Check Constraint Error)
-- INSERT INTO students VALUES (111, 'Amit', 15, 'Delhi', 1);