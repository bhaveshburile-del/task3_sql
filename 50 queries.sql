select * from college1;

insert into college1 (id, name, address, contact_no, total_student, grade, total_staff, col47)
values
(31, 'City College', 'Nagpur', 98765, 1200, 'A', 80, '23'),
(32, 'Modern Institute', 'Delhi', 98234, 950, 'B', 70, '23'),
(33, 'Bright Future College', 'Mumbai', 98900, 1500, 'A', 100, '23');


select distinct(address) from college1;

select total_staff from college1 where total_staff > 50;

select total_staff from college1 where total_staff < 50;

select * from college;

select name, grade from college1 WHERE grade = 'A';

select * from college1 WHERE grade = 'A' AND total_student > 1000;

select * from college1 WHERE grade = 'A' OR grade = 'B';

select name, total_student from college1 WHERE total_student BETWEEN 900 AND 1300;

select * from college;

SELECT name, total_student FROM college1 WHERE total_student BETWEEN 900 AND 1300;

SELECT name, address FROM college1 WHERE address IN ('Delhi', 'Mumbai', 'Pune');

SELECT * FROM college1 LIMIT 5 OFFSET 3;

SELECT DISTINCT address FROM college1;

DELETE FROM college1 WHERE id = 25;

select * from college;

ALTER TABLE college1 ADD COLUMN established_year INT DEFAULT 2020;

ALTER TABLE college1 DROP COLUMN col47;

ALTER TABLE college1 ADD CONSTRAINT chk_staff CHECK (total_staff > 30);

CREATE TABLE department (
    dept_id PRIMARY KEY,
    dept_name VARCHAR(50),
    college_id INT,
    FOREIGN KEY (college_id) REFERENCES college1(id)
);

SELECT c.name, d.dept_name
FROM college1 c
JOIN department d ON c.id = d.college_id;

select * from college;

SELECT grade, COUNT(*) AS total_colleges
FROM college1
GROUP BY grade;

SELECT grade, AVG(total_student) AS avg_students
FROM college1
GROUP BY grade
HAVING AVG(total_student) > 1000;


SELECT SUM(total_student) AS total_students from college1;

SELECT MIN(total_student) AS total_students from college1;

SELECT MAX(total_student) AS total_students from college1;

SELECT AVG(total_student) AS total_students from college1;

SELECT COUNT(total_student) AS total_students from college1;
	

SELECT name, grade FROM college1 WHERE grade = 'A'
UNION
SELECT name, grade FROM college1 WHERE grade = 'B';

select * from college;

SELECT name, grade FROM college1 WHERE address = 'Mumbai'
INTERSECT
SELECT name, grade FROM college1 WHERE grade = 'A';

SELECT name FROM college1 WHERE grade = 'A'
EXCEPT
SELECT name FROM college1 WHERE address = 'Mumbai';

SELECT COUNT(*) AS cardinality FROM college1;

ALTER TABLE college1 
ADD COLUMN email VARCHAR(100),
ADD COLUMN website VARCHAR(100);

ALTER TABLE college1 RENAME COLUMN col47 TO record_code;

ALTER TABLE colleges_master
ALTER COLUMN grade SET DEFAULT 'B';

UPDATE colleges_master
SET total_student = total_student + 100,
    total_staff = total_staff + 5
WHERE address = 'Mumbai';

DELETE FROM colleges_master
WHERE total_student < 700;

select * from college;

SELECT name, address, grade
FROM colleges_master
WHERE grade NOT IN ('C');

SELECT name AS college_name, total_student AS students FROM colleges_master;

SELECT c.name, COUNT(d.dept_id) AS total_departments
FROM colleges_master c
JOIN department d ON c.id = d.college_id
GROUP BY c.name;

SELECT c.name, d.dept_name
FROM colleges_master c
LEFT JOIN department d ON c.id = d.college_id;

SELECT d.dept_name, c.name
FROM colleges_master c
RIGHT JOIN department d ON c.id = d.college_id;

SELECT c.name, d.dept_name
FROM colleges_master c
FULL OUTER JOIN department d ON c.id = d.college_id;

ALTER TABLE colleges_master ADD COLUMN admission_date DATE DEFAULT CURRENT_DATE;

select * from college;

SELECT name, admission_date FROM colleges_master;

CREATE INDEX idx_address ON colleges_master(address);

SELECT COUNT(DISTINCT name) AS total_unique_colleges FROM colleges_master;

SELECT grade, COUNT(*) AS total_colleges
FROM college1
GROUP BY grade;

ALTER TABLE college1 ADD CONSTRAINT chk_staff CHECK (total_staff > 30);

SELECT name, total_student FROM college1 ORDER BY total_student ASC;

SELECT name FROM college c
WHERE EXISTS (
    SELECT 1 FROM department d WHERE c.id = d.college_id
);

select * from college;


