--1. horizontal
--show me smartphones that are cheaper than 15 thousand
SELECT *
FROM cheap_smartphone_less15k;

--2. vertical;
--show custjmers' first names, last names, and phone numbers
SELECT *
FROM show_customers;

--3. mixed;
--show names employees whose last name or first name starts with the letter 'V'
SELECT *
FROM  employee_name_start_V;

--4. with joining;
--show the first and last name and positions of employees
SELECT *
FROM employee_positions;

--5. with subquery;
--show the brand, model and color of all products
SELECT *
FROM product_colors;

--6. with the union;
--show contact names and phone numbers of employees, suppliers, and customers
SELECT *
FROM all_contacts;

--7. view on the select from another one view;
--(show me smartphones(only model) that are cheaper than 30 thousand)1 and prise must be more then 25 
SELECT *
FROM cheap_smartphone_25_30k;

--8. view with check option
--show the company name, contact person and phone number of suppliers
SELECT *
FROM suppliers_numbers;