-- SQL practice starter. Complete the TODOs before initializing a fresh volume.
CREATE SCHEMA IF NOT EXISTS practice;

CREATE TABLE IF NOT EXISTS practice.products (
    id serial PRIMARY KEY,
    name varchar NOT NULL,
    price numeric(10, 2) NOT NULL
);

COPY practice.products (id, name, price)
FROM '/data/products.csv' DELIMITER ',' CSV HEADER;

-- TODO: Define practice.customers using data/customers.csv and the diagram.
-- TODO: COPY the customer rows from /data/customers.csv with CSV HEADER.
-- TODO: Define practice.orders and load /data/orders.csv.
-- TODO: Define practice.line_items and load /data/line_items.csv.
-- TODO: Define practice.events and load /data/events.csv.
-- Do not add foreign-key constraints for this exercise.
-- The uncompleted starter deliberately loads only products and remains valid SQL.
