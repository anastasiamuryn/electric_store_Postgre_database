--PROCEDURES
--1. update product price for a certain percentage of a certain category
CREATE OR REPLACE PROCEDURE update_category_prices(
	precentage DECIMAL
	,p_category VARCHAR
)
AS $$
BEGIN
	UPDATE Products 
	SET price=price + (price*(precentage/100))
	WHERE category_id IN(
		SELECT category_id
		FROM Categories 
		WHERE category_name=p_category
	);
END;
$$ LANGUAGE plpgsql;

--2 fill basket
CREATE OR REPLACE PROCEDURE fill_basket(
	p_customer_id INT
	,p_product_id INT
	,p_quantity INT
	,p_address VARCHAR
	,p_city VARCHAR
	,P_country VARCHAR
)
AS $$
BEGIN
	INSERT INTO Baskets(product_id, 
        quantity, 
        customer_id, 
        delivery_address, 
        delivery_city, 
        delivery_country)
	VALUES(
		p_product_id, 
        p_quantity, 
        p_customer_id, 
        p_address, 
        p_city, 
        p_country
	);
END;
$$ LANGUAGE plpgsql;

--3.fill orders
CREATE OR REPLACE PROCEDURE create_order(
    p_basket_id INT
    ,p_employee_id INT
)
AS $$
BEGIN
    INSERT INTO Orders (status, order_date , ship_date, basket_id, employee_id) 
    VALUES (false, CURRENT_DATE, NULL, p_basket_id, p_employee_id);
END;
$$ LANGUAGE plpgsql;

--4.Switching that the product is available, for example, if the purchase has already taken place
CREATE OR REPLACE PROCEDURE activate_product(p_id INT)
AS $$
BEGIN
    UPDATE Products
    SET availability = true
    WHERE product_id = p_id;
END;
$$ LANGUAGE plpgsql;

--5 cancel order
CREATE OR REPLACE PROCEDURE cancel_order(p_order_id INT)
AS $$
BEGIN
    DELETE FROM Orders 
    WHERE order_id = p_order_id;
END;
$$ LANGUAGE plpgsql;