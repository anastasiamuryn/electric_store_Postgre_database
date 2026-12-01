CREATE FUNCTION  price_with_discount
(
	p_product_id INT
	,p_discount DECIMINAL
)
RETURNS DECIMINAL
AS  $$
DECLARE
	v_price DECIMINAL
BEGIN
	SELECT p.price INTO v_price
	FROM Products p
	WHERE p.product_id=p_product_id

	IF v_price IS NULL THEN
		RETURN 
	RETURN DECIMINAL
END;

SELECT product_name
, price
, price_with_discount(price, 15) AS new_price
FROM Products;

--2. Show customer order sum for each order
CREATE OR REPLACE FUNCTION customer_order_sum
(
	c_customer_id INT
)
RETURNS TABLE(
	order_id INT
	, order_date DATE
	, order_sum DECIMAL
) AS $$
BEGIN
	RETURN QUERY
	SELECT o.order_id  
	, o.order_date 
	, ROUND(SUM(p.price*b.quantity),2)
	FROM Orders o
	JOIN Baskets b ON b.basket_id = o.basket_id
	JOIN Products p ON b.product_id = p.product_id
	WHERE b.customer_id=c_customer_id AND o.status=true
	GROUP BY o.order_id, o.order_date;
END;
$$ LANGUAGE plpgsql;

SELECT *
FROM customer_order_sum(89);


