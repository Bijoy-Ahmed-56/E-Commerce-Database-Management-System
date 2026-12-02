USE ecommerce_db;

-- Insert sample categories
INSERT INTO categories (category_name, description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Clothing', 'Men and women clothing products'),
('Books', 'Educational and general books'),
('Home Appliances', 'Household electrical appliances'),
('Sports', 'Sports equipment and accessories');


-- Insert sample customers
INSERT INTO customers (first_name, last_name, email, phone, address)
VALUES
('Rahim', 'Ahmed', 'rahim@gmail.com', '01710000001', 'Dhaka, Bangladesh'),
('Karim', 'Hasan', 'karim@gmail.com', '01710000002', 'Chittagong, Bangladesh'),
('Nusrat', 'Jahan', 'nusrat@gmail.com', '01710000003', 'Sylhet, Bangladesh'),
('Sadia', 'Akter', 'sadia@gmail.com', '01710000004', 'Rajshahi, Bangladesh'),
('Tanvir', 'Hossain', 'tanvir@gmail.com', '01710000005', 'Khulna, Bangladesh');

-- Insert sample products
INSERT INTO products (product_name, description, price, category_id)
VALUES
('Smartphone', 'Android smartphone with 128GB storage', 25000.00, 1),
('Laptop', 'Core i5 laptop with 16GB RAM', 65000.00, 1),
('T-Shirt', 'Cotton casual T-shirt', 800.00, 2),
('Java Programming Book', 'Beginner to advanced Java programming', 600.00, 3),
('Electric Blender', 'Kitchen blender with multiple speed settings', 2500.00, 4),
('Football', 'Standard size football', 1200.00, 5);

-- Insert sample inventory
INSERT INTO inventory (product_id, quantity)
VALUES
(7, 50),
(8, 25),
(9, 100),
(10, 40),
(11, 30),
(12, 60);

-- Insert sample orders
INSERT INTO orders (customer_id, status, total_amount)
VALUES
(1, 'Delivered', 25000.00),
(2, 'Shipped', 65000.00),
(3, 'Pending', 1600.00),
(4, 'Processing', 1200.00),
(5, 'Delivered', 2500.00);

-- Insert sample order details
INSERT INTO order_details (order_id, product_id, quantity, unit_price)
VALUES
(1, 7, 1, 25000.00),
(2, 8, 1, 65000.00),
(3, 9, 2, 800.00),
(4, 12, 1, 1200.00),
(5, 11, 1, 2500.00);

-- Insert sample payments
INSERT INTO payments (order_id, payment_method, payment_amount, payment_status)
VALUES
(1, 'Credit Card', 25000.00, 'Paid'),
(2, 'Bank Transfer', 65000.00, 'Paid'),
(3, 'Cash on Delivery', 1600.00, 'Pending'),
(4, 'Mobile Banking', 1200.00, 'Paid'),
(5, 'Credit Card', 2500.00, 'Paid');