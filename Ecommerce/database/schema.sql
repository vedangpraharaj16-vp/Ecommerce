-- E-Commerce Database Schema for College Project
 CREATE DATABASE IF NOT EXISTS ecommerce_db; USE ecommerce_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(100) DEFAULT 'General',
    price DECIMAL(10,2) NOT NULL,
    image VARCHAR(500) DEFAULT 'https://via.placeholder.com/300x300?text=Product',
    stock INT DEFAULT 100,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    product_id INT,
    quantity INT NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY unique_cart (user_id, product_id)
);

CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('Pending', 'Confirmed', 'Shipped', 'Delivered') DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Sample Data: Admin User (email: admin@ecommerce.com, pass: admin123)
INSERT IGNORE INTO users (name, email, password, role) VALUES 
('Admin User', 'admin@ecommerce.com', 'admin123', 'admin');

-- Sample Products (add more via admin dashboard)
INSERT IGNORE INTO products (name, description, category, price, image) VALUES 
('iPhone 15', 'Latest smartphone with advanced camera', 'Electronics', 999.99, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=300'),
('Samsung Laptop', 'High-performance laptop for work', 'Electronics', 1299.99, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=300'),
('Nike Shoes', 'Comfortable running shoes', 'Fashion', 89.99, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300'),
('Coffee Mug', 'Ceramic mug for coffee lovers', 'Home', 12.99, 'https://images.unsplash.com/photo-1570784332178-d0962e93ef49?w=300');
