CREATE ROLE it_administrator WITH LOGIN PASSWORD 'admin';
GRANT USAGE ON SCHEMA public TO it_administrator;
GRANT ALL PRIVILEGES ON SCHEMA public TO it_administrator;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO it_administrator; 
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO it_administrator;
GRANT ALL PRIVILEGES ON cheap_smartphone_less30k
, show_customers
, employee_name_start_V
, employee_positions
, product_colors
, all_contacts
, cheap_smartphone_25_30k
, suppliers_numbers
, my_basket
TO it_administrator;



CREATE ROLE customer WITH LOGIN PASSWORD 'customer';
GRANT USAGE ON SCHEMA public TO customer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO customer;
GRANT SELECT ON products
, brands
, categories
, product_characteristics
, characteristics_value
TO customer;
GRANT SELECT, INSERT, UPDATE, DELETE ON my_basket TO customer;

GRANT SELECT ON cheap_smartphone_less30k TO customer;
GRANT SELECT ON cheap_smartphone_25_30k TO customer;
GRANT SELECT ON product_colors TO customer;



CREATE ROLE sales_consultant WITH LOGIN PASSWORD 'seler';
GRANT USAGE ON SCHEMA public TO sales_consultant;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_consultant;
GRANT SELECT, INSERT, UPDATE ON orders
, customers 
TO sales_consultant;
GRANT SELECT ON products
, brands
, categories
, product_characteristics
, characteristics_value
, baskets
TO sales_consultant;

GRANT SELECT ON cheap_smartphone_less30k TO sales_consultant;
GRANT SELECT ON cheap_smartphone_25_30k TO sales_consultant;
GRANT SELECT ON product_colors TO sales_consultant;
GRANT SELECT ON show_customers TO sales_consultant;
GRANT SELECT ON all_contacts TO sales_consultant;



