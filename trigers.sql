--TRIGERS
--1. when updete status "true", then also update ship_date as today date
CREATE OR REPLACE FUNCTION status_data_update()
RETURNS TRIGGER
AS $$
BEGIN
	IF NEW.status = true AND OLD.status = false THEN
		NEW.ship_date = CURRENT_DATE;
	END IF;
	RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER data_status_update
BEFORE UPDATE OF status ON Orders 
FOR EACH ROW
EXECUTE FUNCTION status_data_update();

--2. when user try delete customer, who have active order show message
CREATE OR REPLACE FUNCTION delete_customer()
RETURNS TRIGGER
AS $$
BEGIN
	IF EXISTS(
				SELECT 1
				FROM Baskets b
				JOIN Orders o ON b.basket_id=o.basket_id
				WHERE b.customer_id=OLD.customer_id
	)THEN
		RAISE EXCEPTION 'You can not delete customer, becouse he(she) has active orders';
	END IF;
	RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER del_customer
BEFORE DELETE ON Customers
FOR EACH ROW 
EXECUTE FUNCTION delete_customer();

--3. If user want add anavalibaily product to basket, show massage
CREATE OR REPLACE FUNCTION add_anavalibaily_product()
RETURNS TRIGGER
AS $$
BEGIN
	IF(
		SELECT p.availability
		FROM Products p
		WHERE p.product_id=NEW.product_id
	)=false THEN
		RAISE EXCEPTION 'Product is anavalibaily';
	END IF;
	RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER insert_anval_product
BEFORE INSERT ON Baskets
FOR EACH ROW 
EXECUTE FUNCTION add_anavalibaily_product();
