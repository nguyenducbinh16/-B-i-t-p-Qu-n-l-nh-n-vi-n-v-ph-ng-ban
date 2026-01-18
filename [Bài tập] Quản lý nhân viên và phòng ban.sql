create table department(
id serial primary key,
name varchar(50)
);
CREATE TABLE employees (
id SERIAL PRIMARY KEY,
full_name VARCHAR(100),
department_id INT,
salary NUMERIC(10,2)
);
INSERT INTO department (name)
VALUES
('Kế toán'),
('Nhân sự'),
('Kỹ thuật'),
('Kinh doanh');
INSERT INTO employees (full_name, department_id, salary)
VALUES
('Nguyễn Văn An', 1, 12000000.00),
('Trần Thị Bình', 2, 10000000.00),
('Lê Văn Cường', 3, 18000000.00),
('Phạm Thị Dung', 4, 15000000.00),
('Hoàng Văn Em', 3, 20000000.00);

SELECT 
    e.full_name,
    d.name AS department_name,
    e.salary
FROM employees e
INNER JOIN department d
    ON e.department_id = d.id;

SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM department d
INNER JOIN employees e
    ON d.id = e.department_id
GROUP BY d.name;

SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM department d
INNER JOIN employees e
    ON d.id = e.department_id
GROUP BY d.name
HAVING AVG(e.salary) > 10000000;

SELECT
    d.id,
    d.name AS department_name
FROM department d
LEFT JOIN employees e
    ON d.id = e.department_id
WHERE e.id IS NULL;
