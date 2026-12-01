DROP TABLE IF EXISTS Characteristics_value;
DROP TABLE IF EXISTS Orders;

DROP TABLE IF EXISTS Baskets;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Employees;

DROP TABLE IF EXISTS Products;

DROP TABLE IF EXISTS Product_characteristics;
DROP TABLE IF EXISTS Brands;
DROP TABLE IF EXISTS Categories;
DROP TABLE IF EXISTS Colors;
DROP TABLE IF EXISTS Suppliers;
DROP TABLE IF EXISTS Positions;

--таблиці довідники

CREATE TABLE Brands (
	brand_id serial,
	brand_name varchar(50) not null unique,
	primary key(brand_id)
);

CREATE TABLE Categories (
	category_id serial,
	category_name varchar(50) not null unique,
	primary key(category_id)
);

CREATE TABLE Colors (
	color_id serial,
	color_name varchar(30) not null unique,
	primary key(color_id)
);

CREATE TABLE Positions(
	position_id serial,
	position_name varchar(30) not null unique,
	primary key(position_id)
);

CREATE TABLE Product_characteristics (
	characteristic_id serial,
	characteristics_name varchar(50) not null unique,
	primary key(characteristic_id)
);

CREATE TABLE Suppliers (
	supplier_id serial,
	company_name varchar(30) not null unique,
	contact_name varchar(30),
	phone_number varchar(20),
	address varchar(50),
	city varchar(15),
	country varchar(15),
	primary key(supplier_id)
);

--основні таблиці

CREATE TABLE Employees (
	employee_id serial,
	first_name varchar(20) not null,
	last_name varchar(20) not null,
	phone_number varchar(20),
	position_id integer not null,
	primary key(employee_id),
	foreign key(position_id) REFERENCES Positions(position_id)
);

CREATE TABLE Products (
	product_id serial,
	product_name varchar(100) not null,
	price decimal(10,2) not null check (price>0),
	brand_id integer,
	category_id integer not null,
	availability boolean default true,
	weight decimal(10,3) check(weight>0),
	color_id integer,
	supplier_id integer,
	primary key(product_id),
	foreign key(brand_id) REFERENCES Brands(brand_id),
	foreign key(category_id) REFERENCES Categories(category_id),
	foreign key(color_id) REFERENCES Colors(color_id),
	foreign key(supplier_id) REFERENCES Suppliers(supplier_id)
);

CREATE TABLE Baskets (
	basket_id serial,
	product_id integer not null,
	quantity integer not null check(quantity>0),
	new_field integer,
	delivery_address text,
	delivery_city varchar(15),
	delivery_country varchar(15),
	primary key(basket_id),
	foreign key(product_id) REFERENCES Products(product_id)
);

CREATE TABLE Customers (
	customer_id serial,
	first_name varchar(20) not null,
	last_name varchar(20) not null,
	phone_number varchar(20) not null,
	city varchar(15),
	country varchar(15),
	primary key(customer_id)
);

CREATE TABLE Orders (
	order_id serial,
	status boolean,
	order_date date not null,
	ship_date date check(ship_date>=order_date),
	basket_id integer not null,
	customer_id integer not null,
	employee_id integer,
	primary key(order_id),
	foreign key(basket_id) REFERENCES Baskets(basket_id),
	foreign key(employee_id) REFERENCES Employees(employee_id),
	foreign key(customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Characteristics_value (
	product_id integer not null,
	characteristics_id integer not null,
	characteristic_value text,
	primary key(product_id, characteristics_id),
	foreign key(product_id) REFERENCES Products(product_id),
	foreign key(characteristic_id) REFERENCES Product_characteristics(characteristic_id)
);

CREATE INDEX idx_product_name ON Products(product_name);
CREATE INDEX idx_employee_full_name ON Employees(first_name, last_name);
CREATE INDEX idx_customer_full_name ON Customers(first_name, last_name);
CREATE INDEX idx_employee_position ON Employees(position_id);
CREATE INDEX idx_char_val_id ON Characteristics_value(characteristic_id);


