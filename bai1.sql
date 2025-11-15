DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10, 2)
);

INSERT INTO Orders (customer_id, order_date, total_amount)
SELECT 
    (RANDOM() * 1000)::INT + 1, 
    NOW() - (RANDOM() * 365)::INT * '1 day'::INTERVAL,
    RANDOM() * 5000 + 50
FROM 
    generate_series(1, 100000); 

EXPLAIN ANALYZE SELECT * FROM Orders WHERE customer_id = 123;

CREATE INDEX idx_orders_customer_id ON Orders (customer_id);
EXPLAIN ANALYZE SELECT * FROM Orders WHERE customer_id = 123;