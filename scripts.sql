-- TASK 1
CREATE SCHEMA LibraryManagement;

use LibraryManagement;


CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(50) NOT NULL
);

CREATE TABLE genres(
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL 
);

CREATE TABLE books(
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    publication_year YEAR,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE users(
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE borrowed_books(
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    user_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- TASK 2

INSERT INTO authors (author_name) VALUES ('J.K. Rowling'), ('George R.R. Martin');
INSERT INTO genres (genre_name) VALUES ('Fantasy'), ('Science Fiction');
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES 
('Harry Potter and the Philosopher\"s Stone', 1997, 1, 1),
('A Game of Thrones', 1996, 2, 1);

INSERT INTO users (username, email) VALUES ('john_doe', 'john_doe@gmail.com'), ('jane_smith', 'jane_smith@gmail.com');
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES 
(1, 1, '2024-01-15', '2024-02-15'),
(2, 2, '2024-01-20', '2024-02-20');

-- TASK 3
SELECT
    od.id            AS order_detail_id,
    od.order_id,
    od.product_id,
    od.quantity,

    o.date           AS order_date,
    o.customer_id,
    o.employee_id,
    o.shipper_id,

    p.name           AS product_name,
    p.price          AS product_price,
    p.category_id,
    p.supplier_id,

    c.name           AS category_name,

    sh.name          AS shipper_name,
    sh.phone         AS shipper_phone,

    sup.name         AS supplier_name,
    sup.city         AS supplier_city,
    sup.country      AS supplier_country
FROM order_details AS od
INNER JOIN orders AS o
    ON od.order_id = o.id
INNER JOIN products AS p
    ON od.product_id = p.id
INNER JOIN categories AS c
    ON p.category_id = c.id 
INNER JOIN shippers AS sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers AS sup
    ON p.supplier_id = sup.id



-- TASK 4

-- 4. Виконайте запити, перелічені нижче.

-- 4.1 Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).
-- ВІДПОВІДЬ: 518


SELECT COUNT(*) AS total_rows
FROM order_details AS od
INNER JOIN orders AS o
    ON od.order_id = o.id
INNER JOIN products AS p
    ON od.product_id = p.id
INNER JOIN shippers AS sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers AS sup
    ON p.supplier_id = sup.id
    INNER JOIN categories AS c
    ON p.category_id = c.id ;



-- 4.2 Змініть декілька операторів INNER на LEFT чи RIGHT. Визначте, що відбувається з кількістю рядків. Чому? Напишіть відповідь у текстовому файлі.

-- ВІДПОВІДЬ: Зміна INNER JOIN на LEFT JOIN або RIGHT JOIN може збільшити кількість рядків у результаті, але в мене нічого не змінилося, оскільки всі записи в основній таблиці мають відповідні записи в приєднаних таблицях.

SELECT COUNT(*) AS total_rows
FROM order_details AS od
RIGHT JOIN orders AS o
    ON od.order_id = o.id
RIGHT JOIN products AS p
    ON od.product_id = p.id
LEFT JOIN shippers AS sh
    ON o.shipper_id = sh.id
LEFT JOIN suppliers AS sup
    ON p.supplier_id = sup.id
    LEFT JOIN categories AS c
    ON p.category_id = c.id ;

-- 4.3 На основі запита з пункта 3 виконайте наступне: оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.
SELECT
    od.id            AS order_detail_id,
    od.order_id,
    od.product_id,
    od.quantity,

    o.date           AS order_date,
    o.customer_id,
    o.employee_id,
    o.shipper_id,

    p.name           AS product_name,
    p.price          AS product_price,
    p.category_id,
    p.supplier_id,

    c.name           AS category_name,

    sh.name          AS shipper_name,
    sh.phone         AS shipper_phone,

    sup.name         AS supplier_name,
    sup.city         AS supplier_city,
    sup.country      AS supplier_country
FROM order_details AS od
INNER JOIN orders AS o
    ON od.order_id = o.id
INNER JOIN products AS p
    ON od.product_id = p.id
INNER JOIN categories AS c
    ON p.category_id = c.id 
INNER JOIN shippers AS sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers AS sup
    ON p.supplier_id = sup.id
WHERE o.employee_id > 3 AND o.employee_id <= 10;
 
-- 4.4 Згрупуйте за іменем категорії, порахуйте кількість рядків у групі, середню кількість товару (кількість товару знаходиться в order_details.quantity)
SELECT
    c.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o
    ON od.order_id = o.id
INNER JOIN products AS p
    ON od.product_id = p.id
INNER JOIN shippers AS sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers AS sup
    ON p.supplier_id = sup.id
INNER JOIN categories AS c
    ON p.category_id = c.id
WHERE o.employee_id > 3 
  AND o.employee_id <= 10
GROUP BY c.name;


-- 4.5 Відфільтруйте рядки, де середня кількість товару більша за 21.
SELECT
    c.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o
    ON od.order_id = o.id
INNER JOIN products AS p
    ON od.product_id = p.id
INNER JOIN shippers AS sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers AS sup
    ON p.supplier_id = sup.id
INNER JOIN categories AS c
    ON p.category_id = c.id
WHERE 
   o.employee_id > 3 
  AND o.employee_id <= 10
GROUP BY c.name
HAVING AVG(od.quantity) > 21;

-- 4.6 Відсортуйте рядки за спаданням кількості рядків.
SELECT
    c.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o
    ON od.order_id = o.id
INNER JOIN products AS p
    ON od.product_id = p.id
INNER JOIN shippers AS sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers AS sup
    ON p.supplier_id = sup.id
INNER JOIN categories AS c
    ON p.category_id = c.id
WHERE 
   o.employee_id > 3 
  AND o.employee_id <= 10
GROUP BY c.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC;
-- 4.7 Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.

SELECT
    c.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details AS od
INNER JOIN orders AS o
    ON od.order_id = o.id
INNER JOIN products AS p
    ON od.product_id = p.id
INNER JOIN shippers AS sh
    ON o.shipper_id = sh.id
INNER JOIN suppliers AS sup
    ON p.supplier_id = sup.id
INNER JOIN categories AS c
    ON p.category_id = c.id
WHERE 
   o.employee_id > 3 
  AND o.employee_id <= 10
GROUP BY c.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC
LIMIT 4 OFFSET 1;
