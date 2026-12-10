CREATE DATABASE library_db;
USE library_db;

CREATE TABLE branches (
    branch_id   VARCHAR(5)  PRIMARY KEY,
    branch_name VARCHAR(50) NOT NULL,
    location    VARCHAR(30)
);

CREATE TABLE members (
    mem_id      VARCHAR(5)   PRIMARY KEY,
    mem_name    VARCHAR(50)  NOT NULL,
    branch_id   VARCHAR(5)   NULL,
    referred_by VARCHAR(5)   NULL,
    annual_fee  DECIMAL(8,2) NOT NULL,
    city        VARCHAR(30),
    FOREIGN KEY (branch_id)   REFERENCES branches(branch_id),
    FOREIGN KEY (referred_by) REFERENCES members(mem_id)
);

CREATE TABLE books (
    book_id   VARCHAR(5)  PRIMARY KEY,
    title     VARCHAR(100) NOT NULL,
    branch_id VARCHAR(5),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE loans (
    mem_id        VARCHAR(5),
    book_id       VARCHAR(5),
    days_borrowed INT,
    PRIMARY KEY (mem_id, book_id),
    FOREIGN KEY (mem_id)  REFERENCES members(mem_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

INSERT INTO branches VALUES
('B01','Main Library','Block A'),
('B02','Science Library','Block B'),
('B03','Law Library','Block C'),
('B04','Digital Library','Block D'),
('B05','Archives','Block E');

INSERT INTO members VALUES
('M201','Nisha','B01',NULL,1200,'Kochi'),
('M202','Omar','B01','M201',800,'Thrissur'),
('M203','Pooja','B02',NULL,1000,'Kottayam'),
('M204','Qadir','B03','M203',600,'Kochi'),
('M205','Riya','B03','M204',900,'Aluva'),
('M206','Sanjay',NULL,'M201',500,'Kochi');

INSERT INTO books VALUES
('BK01','Database Systems','B01'),
('BK02','Constitutional Law','B03'),
('BK03','Quantum Physics','B02'),
('BK04','Digital Archiving','B05');

INSERT INTO loans VALUES
('M201','BK01',14),
('M202','BK01',10),
('M203','BK03',21),
('M204','BK02',7),
('M206','BK04',5);

SELECT * FROM members;

-- Task 4: INNER JOIN
SELECT m.mem_name, b.branch_name
FROM members m
INNER JOIN branches b
    ON m.branch_id = b.branch_id;

-- Task 5: LEFT JOIN
SELECT m.mem_name, b.branch_name
FROM members m
LEFT JOIN branches b
    ON m.branch_id = b.branch_id;
    
    -- Task 6: RIGHT JOIN
SELECT b.branch_name, m.mem_name
FROM members m
RIGHT JOIN branches b
    ON m.branch_id = b.branch_id;

-- Task 7: FULL OUTER JOIN equivalent
SELECT m.mem_name, b.branch_name
FROM members m
LEFT JOIN branches b
    ON m.branch_id = b.branch_id
UNION
SELECT m.mem_name, b.branch_name
FROM members m
RIGHT JOIN branches b
    ON m.branch_id = b.branch_id;
    
    -- Task 8: SELF JOIN
SELECT m.mem_name AS member, r.mem_name AS referred_by
FROM members m
LEFT JOIN members r
    ON m.referred_by = r.mem_id;

-- Task 9: CROSS JOIN
SELECT b.branch_name, bk.title
FROM branches b
CROSS JOIN books bk;

-- Task 10: Subquery in WHERE
SELECT mem_name, annual_fee
FROM members
WHERE annual_fee > (SELECT AVG(annual_fee) FROM members);

-- Task 11: Subquery in FROM
SELECT b.branch_name, t.avg_fee
FROM (
    SELECT branch_id, AVG(annual_fee) AS avg_fee
    FROM members
    WHERE branch_id IS NOT NULL
    GROUP BY branch_id
) AS t
JOIN branches b
    ON b.branch_id = t.branch_id
WHERE t.avg_fee > 800;

-- Task 12: Subquery in SELECT
SELECT b.branch_name,
       (SELECT COUNT(*)
        FROM members m
        WHERE m.branch_id = b.branch_id) AS member_count
FROM branches b;

-- Task 13: Correlated subquery
SELECT m.mem_name, m.annual_fee
FROM members m
WHERE m.branch_id IS NOT NULL
  AND m.annual_fee > (SELECT AVG(m2.annual_fee)
                      FROM members m2
                      WHERE m2.branch_id = m.branch_id);
                      
-- Task 14a: EXISTS
SELECT b.branch_name
FROM branches b
WHERE EXISTS (SELECT 1
              FROM members m
              WHERE m.branch_id = b.branch_id);

-- Task 14b: NOT EXISTS
SELECT b.branch_name
FROM branches b
WHERE NOT EXISTS (SELECT 1
                  FROM members m
                  WHERE m.branch_id = b.branch_id);

-- Task 15: ANY
SELECT mem_name, annual_fee
FROM members
WHERE annual_fee > ANY (SELECT annual_fee
                        FROM members
                        WHERE branch_id = 'B03');                      
                        
-- Task 16: ALL
SELECT mem_name, annual_fee
FROM members
WHERE annual_fee > ALL (SELECT annual_fee
                        FROM members
                        WHERE branch_id = 'B03');

-- Task 17a: UNION
SELECT branch_id FROM members
UNION
SELECT branch_id FROM books;

-- Task 17b: UNION ALL
SELECT branch_id FROM members
UNION ALL
SELECT branch_id FROM books;

-- Task 17c: INTERSECT
SELECT branch_id FROM members
INTERSECT
SELECT branch_id FROM books;

-- Task 17d: EXCEPT
SELECT branch_id FROM members
EXCEPT
SELECT branch_id FROM books;                        