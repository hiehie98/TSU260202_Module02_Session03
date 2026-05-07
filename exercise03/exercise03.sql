USE session03;

CREATE TABLE orders(
	or_id INT PRIMARY KEY,
    or_date DATETIME DEFAULT current_timestamp,
    total INT NOT NULL
);
SELECT * FROM orders;

CREATE TABLE products(
	pro_id INT PRIMARY KEY,
    pro_name VARCHAR(150) NOT NULL,
    pro_price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 1
);
SELECT * FROM products;

CREATE TABLE order_items(
	or_id INT,
    pro_id INT,
    pro_quantity INT NOT NULL,
		FOREIGN KEY (or_id) REFERENCES orders(or_id),
        FOREIGN KEY (pro_id) REFERENCES products(pro_id)
);
SELECT * FROM order_items;
ALTER TABLE order_items
ADD PRIMARY KEY (or_id, pro_id);