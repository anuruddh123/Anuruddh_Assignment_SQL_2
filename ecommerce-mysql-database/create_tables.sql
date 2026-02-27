
CREATE DATABASE ecommerce;
USE ecommerce;

-- TABLE: customers

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,      
    name VARCHAR(100) NOT NULL,             
    email VARCHAR(100) UNIQUE NOT NULL,     
    address TEXT                            
);


-- TABLE: products

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,      
    name VARCHAR(100) NOT NULL,             
    price DECIMAL(10,2) NOT NULL,           
    description TEXT                       
);


-- TABLE: orders


CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,      
    customer_id INT NOT NULL,               
    order_date DATE,                        
    total_amount DECIMAL(10,2),             
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);


-- NORMALIZATION 

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);


-- Insert customers
INSERT INTO customers (name, email, address) VALUES
('Aman Verma', 'aman.verma@email.com', 'Lucknow, India'),
('Sneha Kapoor', 'sneha.kapoor@email.com', 'Bangalore, India'),
('Rohit Mehta', 'rohit.mehta@email.com', 'Pune, India'),
('Kavya Sharma', 'kavya.sharma@email.com', 'Jaipur, India');

-- Insert products
INSERT INTO products (name, price, description) VALUES
('Product A', 35.00, 'Wireless Mouse'),
('Product B', 120.00, 'Mechanical Keyboard'),
('Product C', 50.00, 'Bluetooth Headphones'),
('Product D', 250.00, 'Smart Watch'),
('Product E', 75.00, 'Portable SSD');

-- Insert orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 7 DAY, 155.00),
(2, CURDATE() - INTERVAL 15 DAY, 250.00),
(3, CURDATE() - INTERVAL 45 DAY, 120.00),
(1, CURDATE() - INTERVAL 3 DAY, 300.00),
(4, CURDATE() - INTERVAL 20 DAY, 75.00);

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 35.00),
(1, 2, 1, 120.00),
(2, 4, 1, 250.00),
(3, 3, 2, 50.00),
(4, 5, 2, 75.00),
(5, 1, 1, 35.00);