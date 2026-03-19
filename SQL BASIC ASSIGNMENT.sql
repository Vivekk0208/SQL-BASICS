-- Q1. Create a New Database and  Table for Employees

create database company_db;
use company_db;
create table employees (
employee_id int primary key,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
salary int,
hire_date date
);

-- Q2. Insert Data into Employees Table
-- Task: Insert the following sample records into the table.

insert into employees (employee_id, first_name, last_name, department, salary, hire_date) values
(101, 'Amit', 'Sharma', 'HR', 50000, '2020-01-15'),
(102, 'Riya', 'Kapoor', 'Sales', 75000, '2019-03-22'),
(103, 'Raj', 'Mehta', 'IT', 90000, '2018-07-11'),
(104, 'Neha', 'Verma', 'IT', 85000, '2021-09-01'),
(105, 'Arjun', 'Singh', 'Finance', 60000, '2022-02-10');

-- Q3. Display All Employee Records Sorted by Salary (Lowest to Highest)
-- Hint: Use the clause on the salary column.

select * from employees
order by salary ASC;

-- Q4. Show Employees Sorted by Department (A–Z) and Salary (High → Low)

select * from employees
order by department ASC, salary DESC;

-- Q5. List All Employees in the IT Department, Ordered by Hire Date (Newest First)

select * from employees
where department= 'IT' 
order by hire_date DESC;

-- Q6. Create and Populate a Sales Table
-- Task: Create a table to track sales data

create table sales (
sale_id int primary key,
customer_name varchar(50),
amount int,
sale_date date
);
insert into sales (sale_id, customer_name, amount, sale_date) values
(1, 'Aditi', 1500, '2024-08-01'),
(2, 'Rohan', 2200, '2024-08-03'),
(3, 'Aditi', 3500, '2024-09-05'),
(4, 'Meena', 2700, '2024-09-15'),
(5, 'Rohan', 4500, '2024-09-25');

-- Q7. Display All Sales Records Sorted by Amount (Highest → Lowest)
-- Hint: Use ORDER BY amount DESC

select * from sales 
order by amount DESC;

-- Q8. Show All Sales Made by Customer “Aditi”
-- Hint: Use WHERE customer_name = 'Aditi'.

select * from sales
where customer_name = 'Aditi';

-- Q9. What is the Difference Between a Primary Key and a Foreign Key?

-- Primary Key is a column that uniquely identifies each record in a table.
-- It does not allow duplicate values.
-- It cannot contain NULL values.
-- Each table can have only one primary key.
-- It helps maintain data integrity in the table.

-- FOREIGN KEY
-- A Foreign Key is a column that links one table to another table.
-- It refers to the Primary Key of another table.
-- It helps create relationships between tables.
-- It can contain duplicate values.
-- It may allow NULL values depending on the table definition.


-- Q10. What Are Constraints in SQL and Why Are They Used?

 -- Constraints in SQL are rules applied to table columns to control the 
 -- type of data that can be stored in a database.They help maintain the accuracy, validity, and integrity,
 -- of data. Constraints prevent invalid or duplicate data from being entered.
 -- Examples include PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, and CHECK.
 


