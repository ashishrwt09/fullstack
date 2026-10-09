-- A1: Create faculty table
CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    email      VARCHAR(100) UNIQUE,
    salary     DECIMAL(10,2),
    dept_id    INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- A2: Add phone column
ALTER TABLE faculty ADD phone VARCHAR(15);

-- A3: Rename column phone to contact_no
ALTER TABLE faculty RENAME COLUMN phone TO contact_no;

-- A4: Drop column contact_no
ALTER TABLE faculty DROP COLUMN contact_no;

-- A5: Drop faculty table
DROP TABLE faculty;