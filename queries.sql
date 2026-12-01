--1. Show the model name and price of a white smartwatch from the manufacturer Sony
SELECT p.product_name
, p.price
FROM Products p
WHERE p.category_id=
(
	SELECT c.category_id
	FROM Categories c
	WHERE category_name LIKE 'Smartphones'
) 
	AND p.color_id=
	(	
		SELECT cl.color_id
		FROM Colors cl
		WHERE cl.color_name LIKE 'White'
	)
	AND p.brand_id=
	(
		SELECT b.brand_id
		FROM Brands b
		WHERE b.brand_name LIKE 'Sony'
	);
	
--2. display the model, band and price of a smartphone with 512GB memory
Select b.brand_name
,p.product_name
,p.price
, cv.characteristic_value
FROM  Products p
JOIN Brands B ON p.brand_id=b.brand_id 
JOIN Categories c ON p.category_id=c.category_id
JOIN Characteristics_value cv ON p.product_id=cv.product_id
JOIN Product_characteristics pc ON cv.characteristic_id=pc.characteristic_id
Where category_name LIKE 'Smartphones'
	AND characteristics_name LIKE 'Storage Capacity'
	AND cv.characteristic_value IN ('512GB');

--3. display the names and surnames and phone numbers of customers who made more than 2 orders
SELECT c.first_name
, c.last_name
, c.phone_number
FROM Customers c
JOIN Baskets b ON c.customer_id=b.customer_id
JOIN Orders o ON o.basket_id=b.basket_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.phone_number
HAVING COUNT(o.order_id)>2;

--4. display the names and surnames of employees who handled Smartphones
SELECT DISTINCT e.first_name
, e.last_name
FROM Employees e
JOIN Orders o ON e.employee_id=o.employee_id
JOIN Baskets b ON o.basket_id=b.basket_id
JOIN Products p ON b.product_id=p.product_id
JOIN Categories ct ON p.category_id=ct.category_id
WHERE ct.category_name LIKE 'Smartphones';

--5. display company names, contact names and phone numbers of suppliers that supply Laptops and Notebooks
SELECT s.company_name
, s.contact_name
, s.phone_number
FROM Suppliers s
JOIN Products p ON p.supplier_id=s.supplier_id
JOIN Categories c ON p.category_id=c.category_id
WHERE c.category_name LIKE 'Laptops & Notebooks';

--6. show the top 3 product that was in the largest quantity in the basket
SELECT  br.brand_name
, p.product_name
FROM Products p
JOIN Brands br ON p.brand_id=br.brand_id 
JOIN Baskets b ON b.product_id=p.product_id
ORDER BY b.quantity DESC
LIMIT 3;

--7. сalculate the average price of a product for each category
SELECT c.category_name
, ROUND(AVG(p.price)::numeric, 2) AS avarage_price
FROM Categories c
JOIN Products p ON p.category_id=c.category_id
GROUP BY c.category_name;

--8. Display the top 5 products that users buy the most and which are out of stock
SELECT  br.brand_name
, p.product_name
, SUM(b.quantity) total_sold
FROM Products p
JOIN Brands br ON p.brand_id=br.brand_id 
JOIN Baskets b ON b.product_id=p.product_id
WHERE p.availability=false
GROUP BY br.brand_name, p.product_name
ORDER BY total_sold DESC
LIMIT 5;

--9. Display employee names if orders they processed were delivered later than 10 days after order confirmation
SELECT DISTINCT e.first_name
, e.last_name
FROM Employees e
JOIN Orders o ON e.employee_id=o.employee_id
WHERE ship_date-order_date > 10;

--10. count how many employees work in each position
SELECT p.position_name
, count(e.employee_id) as number_of_employees
FROM Positions p
JOIN Employees e ON e.position_id=p.position_id
GROUP By p.position_name;

