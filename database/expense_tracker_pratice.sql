CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);


INSERT INTO users (user_name, email)
VALUES
('Amal', 'amal@gmail.com'),
('Naveen', 'naveen@gmail.com'),
('Vikram', 'vikram@gmail.com'),
('satheesh', 'satheesh@gmail.com'),
('jeffy', 'jeffy@gmail.com'),
('Vijay', 'vijay@gmail.com'),
('vignesh', 'vignesh@gmail.com'),
('ganesh', 'ganesh@gmail.com'),
('mani', 'mani@gmail.com');


select * from users;


CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL
);
INSERT INTO categories (category_name)
VALUES
('Food'),
('Travel'),
('Shopping'),
('Bills'),
('dating'),
('loan');

select * from categories;



CREATE TABLE expenses (
    expense_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    description VARCHAR(255),
    expense_date DATE NOT NULL,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);


INSERT INTO expenses
(user_id, category_id, amount, description, expense_date)
VALUES
(1, 1, 250, 'Lunch', '2026-06-01'),
(1, 2, 500, 'Bus Ticket', '2026-06-02'),
(2, 1, 300, 'Dinner', '2026-06-03'),
(2, 3, 1200, 'Shoes', '2026-06-04'),
(3, 2, 5000, 'Flight Ticket', '2026-06-05'),
(3, 4, 2000, 'Electricity Bill', '2026-06-06'),
(1, 3, 800, 'T-Shirt', '2026-06-07');

select * from expenses;

                              -- filtering

  -- Show expenses greater than 1000

select * from expenses where amount >1000;

   -- Show expenses by user 1
select * from expenses where user_id =1;

--   Show Food expenses

SELECT *
FROM expenses
WHERE category_id = 1;


             -- Aggregates

-- Total expense

select sum(amount) as total_expenses
from expenses;

-- Highest expense

select max(amount) as maximum_amount
from expenses;


-- Average expense

SELECT AVG(amount) AS average_expense
FROM expenses;

--                    GROUP BY

-- Total spent by each user

select user_id,sum(amount) as total_amount
from expenses
group by user_id;

-- Total spent per category
SELECT
    category_id,
    SUM(amount) AS total_spent
FROM expenses
GROUP BY category_id;

                                                   -- joins

-- User name with expenses

select u.user_name,e.amount,e.description
from users u
join expenses e
on u.user_id = e. user_id;


-- Category name with expenses

select c.category_name ,sum(e.amount) as total_amount
from categories c 
join expenses e
on c.category_id = e.category_id
group by c.category_name;

-- Join all 3 tables

select *
from expenses e
join users u
on e.user_id = u.user_id 
join categories c
on e.category_id = c.category_id;


select u.user_name,c. category_name ,e.amount
from expenses e
join users u
on e.user_id = u.user_id 
join categories c
on e.category_id = c.category_id;


                                 -- HAVING

-- Users spending more than 1000


SELECT
    user_id,
    SUM(amount) AS total_spent
FROM expenses
GROUP BY user_id
HAVING SUM(amount) > 1000;

-- Subqueries

-- Highest expense record

SELECT *
FROM expenses
WHERE amount = (
    SELECT MAX(amount)
    FROM expenses
);

select max(amount)
from expenses;

select * from expenses;

-- Expenses above average
select *
from expenses where amount >(select avg(amount)
from expenses);

-- Window Function
SELECT
    description,
    amount,
    RANK() OVER (
        ORDER BY amount DESC
    ) AS expense_rank
FROM expenses;

-- Row Number

SELECT
    description,
    amount,
    ROW_NUMBER() OVER (
        ORDER BY amount DESC
    ) AS rn
FROM expenses;


-- Second Highest Expense

WITH ranked_expenses AS
(
    SELECT *,
           DENSE_RANK() OVER (
               ORDER BY amount DESC
           ) AS rnk
    FROM expenses
)
SELECT *
FROM ranked_expenses
WHERE rnk = 2;

-- Partition By

-- Highest expense in each category
SELECT *
FROM
(
    SELECT
        expense_id,
        category_id,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY category_id
            ORDER BY amount DESC
        ) AS rn
    FROM expenses
) t
WHERE rn = 1;


WITH ranked_expenses AS
(
    SELECT
        expense_id,
        category_id,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY category_id
            ORDER BY amount DESC
        ) AS rn
    FROM expenses
)
SELECT *
FROM ranked_expenses
WHERE rn = 1;






























