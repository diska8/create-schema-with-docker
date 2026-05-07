-- =========================================
-- CREATE DATABASE SCHEMA DVD RENTAL
-- DISTRIBUTED SYSTEM & DATABASES
-- =========================================

-- ======================
-- TABLE COUNTRY
-- ======================

CREATE TABLE country (
	country_id SERIAL PRIMARY KEY,
	country VARCHAR(50),
	last_update TIMESTAMP
);

-- ======================
-- TABLE CITY
-- ======================

CREATE TABLE city (
	city_id SERIAL PRIMARY KEY, 
	city VARCHAR(50),
	country_id INT,
	last_update TIMESTAMP,
	FOREIGN KEY (country_id) REFERENCES country(country_id)
);

-- ======================
-- TABLE ADDRESS
-- ======================

CREATE TABLE address (
	address_id SERIAL PRIMARY KEY,
	address VARCHAR(100),
	address2 VARCHAR(100),
	district VARCHAR(50),
	city_id INT,
	postal_code VARCHAR(20),
	phone VARCHAR(20),
	last_update TIMESTAMP,
	FOREIGN KEY (city_id) REFERENCES city(city_id)
);

-- ======================
-- TABLE STORE
-- ======================

CREATE TABLE store (
	store_id SERIAL PRIMARY KEY,
	manager_staff_id INT,
	address_id INT,
	last_update TIMESTAMP
);

-- ======================
-- TABLE CUSTOMER
-- ======================

CREATE TABLE customer (
	customer_id SERIAL PRIMARY KEY,
	store_id INT,
	first_name VARCHAR(45),
	last_name VARCHAR(45),
	email VARCHAR(50),
	address_id INT,
	activebool BOOLEAN,
	create_data DATE,
	last_update TIMESTAMP,
	active INT,
	FOREIGN KEY (store_id) REFERENCES store(store_id),
	FOREIGN KEY (address_id) REFERENCES address(address_id)
);

-- ======================
-- TABLE LANGUAGE
-- ======================

CREATE TABLE language (
	language_id SERIAL PRIMARY KEY,
	name VARCHAR(20),
	last_update TIMESTAMP
);

-- ======================
-- TABLE FILM
-- ======================

CREATE TABLE film (
	film_id SERIAL PRIMARY KEY,
	title VARCHAR(100),
	description TEXT,
	release_year INT,
	language_id INT,
	rental_duration INT,
	rental_rate NUMERIC(4, 2),
	length INT,
	replacement_cost NUMERIC(5, 2),
	rating VARCHAR(10),
	last_update TIMESTAMP,
	special_features TEXT,
	fulltext TEXT,
	FOREIGN KEY (language_id) REFERENCES language(language_id)
);

-- ======================
-- TABLE CATEGORY
-- ======================

CREATE TABLE category (
	category_id SERIAL PRIMARY KEY,
	name VARCHAR(25),
	last_update TIMESTAMP
);

-- ======================
-- TABLE FILM_CATEGORY
-- ======================

CREATE TABLE film_category (
	film_id INT,
	category_id INT,
	last_update TIMESTAMP,
	PRIMARY KEY (film_id, category_id),
	FOREIGN KEY (film_id) REFERENCES film(film_id),
	FOREIGN KEY (category_id) REFERENCES category(category_id)
);

-- ======================
-- TABLE ACTOR
-- ======================

CREATE TABLE actor (
	actor_id SERIAL PRIMARY KEY,
	firstname VARCHAR(45),
	last_name VARCHAR(45),
	last_update TIMESTAMP
);

-- ======================
-- TABLE FILM_ACTOR
-- ======================

CREATE TABLE film_actor (
	actor_id INT,
	film_id INT,
	last_update TIMESTAMP,
	PRIMARY KEY (actor_id, film_id),
	FOREIGN KEY (actor_id) REFERENCES actor(actor_id),
	FOREIGN KEY (film_id) REFERENCES film(film_id)
);

-- ======================
-- TABLE INVENTORY
-- ======================

CREATE TABLE inventory (
	inventory_id SERIAL PRIMARY KEY,
	film_id INT,
	store_id INT,
	last_update TIMESTAMP,
	FOREIGN KEY (film_id) REFERENCES film(film_id),
	FOREIGN KEY (store_id) REFERENCES store(store_id)
);

-- ======================
-- TABLE STAFF
-- ======================

CREATE TABLE staff (
	staff_id SERIAL PRIMARY KEY,
	first_name VARCHAR(45),
	last_name VARCHAR(45),
	address_id INT,
	email VARCHAR(50),
	store_id INT,
	active BOOLEAN,
	username VARCHAR(20),
	password VARCHAR(50),
	last_update TIMESTAMP,
	picture BYTEA,
	FOREIGN KEY (address_id) REFERENCES address(address_id),
	FOREIGN KEY (store_id) REFERENCES store(store_id)
);

-- ======================
-- TABLE RENTAL
-- ======================

CREATE TABLE rental (
	rental_id SERIAL PRIMARY KEY,
	rental_date TIMESTAMP,
	inventory_id INT,
	customer_id INT,
	return_data TIMESTAMP,
	staff_id INT,
	last_update TIMESTAMP,
	FOREIGN KEY (inventory_id) REFERENCES inventory(inventory_id),
	FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
	FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

-- ======================
-- TABLE PAYMENT
-- ======================

CREATE TABLE payment (
	payment_id SERIAL PRIMARY KEY,
	customer_id INT,
	staff_id INT,
	rental_id INT,
	amount NUMERIC(5, 2),
	payment_date TIMESTAMP,
	FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
	FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
	FOREIGN KEY (rental_id) REFERENCES rental(rental_id)
);

-- =========================================
-- HORIZONTAL FRAGMENTATION
-- =========================================

-- CUSTOMER FRAGMENTATION

CREATE TABLE customer_store1 AS
SELECT *
FROM customer
WHERE store_id = 1;

CREATE TABLE customer_store2 AS
SELECT *
FROM customer
WHERE store_id = 2;

-- INVENTORY FRAGMENTATION

CREATE TABLE inventory_store1 AS
SELECT * 
FROM inventory
WHERE store_id = 1;

CREATE TABLE inventory_store2 AS
SELECT *
FROM inventory
WHERE store_id = 2;

-- RENTAL FRAGMENTATION

CREATE TABLE rental_active AS
SELECT *
FROM rental
WHERE return_data IS NULL;

CREATE TABLE rental_finished AS
SELECT *
FROM rental
WHERE return_data IS NOT NULL;



