create database Hospital_db;
use Hospital_db;

CREATE TABLE departments (
    dept_id VARCHAR(5) PRIMARY KEY,
    dept_name VARCHAR(50),
    floor_no INT
);

CREATE TABLE doctors (
    doc_id VARCHAR(5) PRIMARY KEY,
    doc_name VARCHAR(50),
    dept_id VARCHAR(5),
    senior_id VARCHAR(5),
    consult_fee INT,
    city VARCHAR(30),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (senior_id) REFERENCES doctors(doc_id)
);

CREATE TABLE camps (
    camp_id VARCHAR(5) PRIMARY KEY,
    camp_name VARCHAR(100),
    dept_id VARCHAR(5),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE doctor_camp (
    doc_id VARCHAR(5),
    camp_id VARCHAR(5),
    hours INT,
    PRIMARY KEY (doc_id, camp_id),
    FOREIGN KEY (doc_id) REFERENCES doctors(doc_id),
    FOREIGN KEY (camp_id) REFERENCES camps(camp_id)
);
show tables;

INSERT INTO departments VALUES
('D01', 'Cardiology', 1),
('D02', 'Orthopedics', 2),
('D03', 'Pediatrics', 3),
('D04', 'Radiology', 4),
('D05', 'Neurology', 5);

INSERT INTO doctors VALUES
('DR01', 'Meera', 'D01', NULL, 900, 'Kochi'),
('DR02', 'Rahul', 'D01', 'DR01', 700, 'Thrissur'),
('DR03', 'Sneha', 'D02', NULL, 800, 'Kottayam'),
('DR04', 'Arjun', 'D03', 'DR03', 600, 'Kochi'),
('DR05', 'Tina', 'D03', 'DR04', 650, 'Aluva'),
('DR06', 'Imran', NULL, 'DR01', 500, 'Kochi');

INSERT INTO camps VALUES
('CP01', 'Cardiac Checkup Camp', 'D01'),
('CP02', 'Bone Density Camp', 'D02'),
('CP03', 'Child Vaccination Drive', 'D03'),
('CP04', 'Brain Health Study', 'D05');

INSERT INTO doctor_camp VALUES
('DR01', 'CP01', 10),
('DR02', 'CP01', 8),
('DR03', 'CP02', 12),
('DR04', 'CP03', 15),
('DR06', 'CP04', 6);

SELECT * FROM departments;

SELECT * FROM doctors;

SELECT * FROM camps;

SELECT * FROM doctor_camp;

SELECT
    doctors.doc_name,
    departments.dept_name
FROM doctors
INNER JOIN departments
ON doctors.dept_id = departments.dept_id;

SELECT
    doctors.doc_name,
    departments.dept_name
FROM doctors
LEFT JOIN departments
ON doctors.dept_id = departments.dept_id;

SELECT
    departments.dept_name,
    doctors.doc_name
FROM doctors
RIGHT JOIN departments
ON doctors.dept_id = departments.dept_id;

SELECT
    departments.dept_name,
    doctors.doc_name
FROM doctors
LEFT JOIN departments
ON doctors.dept_id = departments.dept_id

UNION

SELECT
    departments.dept_name,
    doctors.doc_name
FROM doctors
RIGHT JOIN departments
ON doctors.dept_id = departments.dept_id;

SELECT
    d1.doc_name AS Doctor,
    d2.doc_name AS Senior_Doctor
FROM doctors d1
LEFT JOIN doctors d2
ON d1.senior_id = d2.doc_id;

SELECT
    departments.dept_name,
    camps.camp_name
FROM departments
CROSS JOIN camps;

SELECT doc_name, consult_fee
FROM doctors
WHERE consult_fee > (
    SELECT AVG(consult_fee)
    FROM doctors
);

SELECT
    departments.dept_name,
    avg_table.average_fee
FROM
    (
        SELECT dept_id, AVG(consult_fee) AS average_fee
        FROM doctors
        WHERE dept_id IS NOT NULL
        GROUP BY dept_id
    ) AS avg_table
JOIN departments
ON avg_table.dept_id = departments.dept_id
WHERE avg_table.average_fee > 650;

SELECT
    d.dept_name,
    (SELECT COUNT(*)
     FROM doctors doc
     WHERE doc.dept_id = d.dept_id) AS doctor_count
FROM departments d;

SELECT doc_name, dept_id, consult_fee
FROM doctors d1
WHERE dept_id IS NOT NULL
AND consult_fee > (
    SELECT AVG(consult_fee)
    FROM doctors d2
    WHERE d2.dept_id = d1.dept_id
);

SELECT dept_id, dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM doctors doc
    WHERE doc.dept_id = d.dept_id
);

SELECT dept_id, dept_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM doctors doc
    WHERE doc.dept_id = d.dept_id
);

SELECT doc_name, dept_id, consult_fee
FROM doctors
WHERE consult_fee > ANY (
    SELECT consult_fee
    FROM doctors
    WHERE dept_id = 'D02'
);

SELECT doc_name, dept_id, consult_fee
FROM doctors
WHERE consult_fee > ALL (
    SELECT consult_fee
    FROM doctors
    WHERE dept_id = 'D02'
);

SELECT dept_id FROM doctors
UNION
SELECT dept_id FROM camps;

SELECT dept_id FROM doctors
UNION ALL
SELECT dept_id FROM camps;

SELECT dept_id FROM doctors
INTERSECT
SELECT dept_id FROM camps;

SELECT dept_id FROM doctors
EXCEPT
SELECT dept_id FROM camps;