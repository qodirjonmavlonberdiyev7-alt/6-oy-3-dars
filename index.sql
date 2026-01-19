
CREATE DATABASE shop_db;
\c shop_db;
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL
);


CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL CHECK (quantity > 0)
);


INSERT INTO customers (name, phone) VALUES
('Ali', '998901111111'),
('Vali', '998902222222'),
('Hasan', '998903333333'),
('Husan', '998904444444'),
('Olim', '998905555555');


INSERT INTO products (name, price) VALUES
('Noutbuk', 8500000),
('Telefon', 4200000),
('Sichqoncha', 120000),
('Klaviatura', 250000),
('Monitor', 1800000);


INSERT INTO orders (customer_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 5, 1),
(4, 4, 3);



SELECT 
    c.name AS customer,
    p.name AS product,
    o.quantity
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN products p ON o.product_id = p.id;



SELECT 
    c.name AS customer_name,
    p.name AS product_name
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN products p ON p.id = o.product_id;


SELECT 
    p.name
FROM products p
LEFT JOIN orders o ON p.id = o.product_id
WHERE o.id IS NULL;


SELECT 
    c.name AS customer,
    p.name AS product,
    o.quantity
FROM orders o
FULL JOIN customers c ON o.customer_id = c.id
FULL JOIN products p ON o.product_id = p.id;

--2-vazifa

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


CREATE TABLE enrollments (
    student_id INT REFERENCES students(id),
    course_id INT REFERENCES courses(id),
    PRIMARY KEY (student_id, course_id)
);


INSERT INTO students (name) VALUES
('Aziz'),
('Bekzod'),
('Dilshod'),
('Nodir'),
('Sardor');


INSERT INTO courses (name) VALUES
('SQL'),
('Python'),
('Web dasturlash'),
('Suniy intellekt'),
('Data Analytics');


INSERT INTO enrollments VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 3),
(4, 2);


SELECT 
    s.name AS student,
    c.name AS course
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON c.id = e.course_id;


SELECT 
    s.name
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.student_id IS NULL;


SELECT 
    c.name
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
WHERE e.course_id IS NULL;

