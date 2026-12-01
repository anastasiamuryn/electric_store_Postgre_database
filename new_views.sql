CREATE OR REPLACE VIEW my_basket AS
SELECT *
FROM baskets b
WHERE b.customer_id = (
    SELECT c.customer_id 
    FROM customers c
    WHERE lower(c.first_name || ' ' || c.last_name) = lower(current_user)
)
WITH LOCAL CHECK OPTION;

