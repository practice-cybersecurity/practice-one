
-- Create schema
CREATE SCHEMA IF NOT EXISTS practice;


-- create and populate tables
create table if not exists practice.PRODUCTS
(
    id  serial primary key,
    name varchar not null,
    price numeric(10, 2) not null
);


COPY practice.PRODUCTS (id, name, price)
FROM '/data/products.csv' DELIMITER ',' CSV HEADER;

-- setup customers table following the example above
-- TODO: Provide the DDL statment to create this table practice.CUSTOMERS
-- Creation of the Customers Table

CREATE TABLE IF NOT EXISTS practice.CUSTOMERS (
    customer_id uuid primary key,
    -- provide the other fields
    device_id uuid,
    location varchar(255), 
    currency varchar(255) 
);
-- TODO: provide the command to copy the customers data in the /data folder into practice.CUSTOMERS
-- Copying of the customers data

COPY practice.CUSTOMERS (customer_id, device_id, location, currency)
FROM '/data/customers.csv' DELIMITER ',' CSV HEADER;


-- TODO: complete the table DDL statement
create table if not exists practice.ORDERS
(
    order_id uuid not null primary key,
    -- provide the other fields
    -- Create ORDERS Table
    customer_id uuid,
    status varchar,
    checked_out_at timestamp
);

-- provide the command to copy orders data into POSTGRES

-- Copying Orders Data
COPY practice.ORDERS (order_id, customer_id, status, checked_out_at)
FROM '/data/orders.csv' DELIMITER ',' CSV HEADER;



create table if not exists practice.LINE_ITEMS
(
    line_item_id serial primary key,
    -- provide the remaining fields
    order_id uuid,
    item_id bigint,
    quantity bigint
);

-- provide the command to copy practice.LINE_ITEMS data into POSTGRES
COPY practice.LINE_ITEMS (line_item_id, order_id, item_id, quantity)
FROM '/data/line_items.csv' DELIMITER ',' CSV HEADER;

-- setup the events table following the examle provided
create table if not exists practice.EVENTS
(
    -- TODO: PROVIDE THE FIELDS
    event_id bigint primary key,
    customer_id uuid,
    event_data jsonb,
    event_timestamp timestamp
);

-- TODO: provide the command to copy practice.EVENTS data into POSTGRES
COPY practice.EVENTS (event_id, customer_id, event_data, event_timestamp)
FROM '/data/events.csv' DELIMITER ',' CSV HEADER;





