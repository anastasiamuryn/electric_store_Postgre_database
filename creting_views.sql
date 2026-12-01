--horizontal
--show smartphones(brand and model) that are cheaper than 30 thousand
CREATE VIEW cheap_smartphone_less30k(brand_name, product_name, price)
AS
SELECT b.brand_name
, p.product_name
, p.price
FROM Products p
JOIN Brands b ON p.brand_id=b.brand_id
JOIN Categories c ON c.category_id=p.category_id
WHERE c.category_name = 'Smartphones'
AND p.price < 30000;

--vertical;
--show customers' first names, last names, and phone numbers
CREATE VIEW show_customers(first_name, last_name, phone_number)
AS
SELECT c.first_name
, c.last_name
, c.phone_number
FROM Customers c;

--mixed;
--show names employees whose last name or first name starts with the letter 'V'
CREATE VIEW employee_name_start_V(first_name, last_name)
AS
SELECT e.first_name
, e.last_name
FROM Employees e
WHERE e.first_name LIKE 'V%' 
OR e.last_name LIKE 'V%';

--with joining;
--show the first and last name and positions of employees
CREATE VIEW employee_positions (first_name, last_name, position_name)
AS
SELECT e.first_name
, e.last_name
, p.position_name
FROM Employees e
JOIN Positions p ON e.position_id=p.position_id;

--with subquery;
--show the brand, model and color of all products
CREATE VIEW product_colors(brand_name, product_name, color)
AS
SELECT 
(
	SELECT b.brand_name
	FROM Brands b
	WHERE b.brand_id=p.brand_id
)
,p.product_name
,(
	SELECT c.color_name
	FROM Colors c
	WHERE c.color_id=p.color_id
)
FROM Products p;

--with the union;
--show contact names and phone numbers of employees, suppliers, and customers
CREATE VIEW all_contacts(contact_name, phone_number)
AS
SELECT e.first_name || ' ' || e.last_name AS contact_name
, e.phone_number
FROM Employees e
UNION
SELECT s.contact_name 
, s.phone_number
FROM Suppliers s
UNION 
SELECT c.first_name || ' ' || c.last_name 
, c.phone_number
FROM Customers c;

--view on the select from another one view;
--(show me smartphones(only model) that are cheaper than 30 thousand)1 and prise must be more then 25
CREATE VIEW cheap_smartphone_25_30k(product_name, price)
AS
SELECT product_name
, price
FROM cheap_smartphone_less30k 
WHERE price>25000;

--view with check option
--show the company name, contact person and phone number of suppliers
CREATE VIEW suppliers_numbers(company_name, contact_name, phone_number)
AS
SELECT s.company_name
, s.contact_name
, s.phone_number
FROM Suppliers s
WITH CHECK OPTION;


