CREATE DATABASE ss02_tsu;
USE ss02_tsu;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATETIME NOT NULL,
    status VARCHAR(10) DEFAULT 'NEW',
    CONSTRAINT check_status CHECK (status IN ('NEW', 'PAID')) 
);

CREATE TABLE SanPham (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(15, 2) NOT NULL
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    -- Thiết lập PRIMARY KEY kép
    PRIMARY KEY (order_id, product_id),
    -- Thiết lập khoá ngoại FOREIGN KEY
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES SanPham(product_id)
);
