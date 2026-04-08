CREATE TABLE products (
                          id SERIAL PRIMARY KEY,
                          name VARCHAR(100),
                          price DECIMAL,
                          last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE FUNCTION update_last_modified()
    RETURNS TRIGGER AS $$
BEGIN
    NEW.last_modified = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

UPDATE products
SET price = 19000000
WHERE name = 'iPhone 15';

SELECT * FROM products;