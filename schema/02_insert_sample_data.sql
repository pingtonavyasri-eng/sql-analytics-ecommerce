
TRUNCATE TABLE order_items RESTART IDENTITY CASCADE;
TRUNCATE TABLE orders RESTART IDENTITY CASCADE;
TRUNCATE TABLE products RESTART IDENTITY CASCADE;
TRUNCATE TABLE users RESTART IDENTITY CASCADE;

-- USERS (20)

INSERT INTO users (full_name, email, city, signup_date) VALUES
('Aarav Mehta', 'aarav.mehta@gmail.com', 'Bangalore', '2024-01-05'),
('Navya Sri J', 'navya.sri@gmail.com', 'Bangalore', '2024-01-10'),
('Rohan Singh', 'rohan.singh@gmail.com', 'Hyderabad', '2024-01-15'),
('Ananya Sharma', 'ananya.sharma@gmail.com', 'Chennai', '2024-01-22'),
('Kiran Rao', 'kiran.rao@gmail.com', 'Mumbai', '2024-02-01'),
('Sneha Iyer', 'sneha.iyer@gmail.com', 'Pune', '2024-02-05'),
('Vikram Nair', 'vikram.nair@gmail.com', 'Kochi', '2024-02-10'),
('Meera Joshi', 'meera.joshi@gmail.com', 'Delhi', '2024-02-14'),
('Arjun Kapoor', 'arjun.kapoor@gmail.com', 'Noida', '2024-02-20'),
('Isha Verma', 'isha.verma@gmail.com', 'Bangalore', '2024-03-01'),
('Rahul Das', 'rahul.das@gmail.com', 'Kolkata', '2024-03-03'),
('Priya Menon', 'priya.menon@gmail.com', 'Chennai', '2024-03-08'),
('Siddharth Jain', 'siddharth.jain@gmail.com', 'Mumbai', '2024-03-10'),
('Neha Reddy', 'neha.reddy@gmail.com', 'Hyderabad', '2024-03-14'),
('Aditya Kulkarni', 'aditya.k@gmail.com', 'Pune', '2024-03-20'),
('Shreya Gupta', 'shreya.gupta@gmail.com', 'Delhi', '2024-03-24'),
('Varun Bhat', 'varun.bhat@gmail.com', 'Bangalore', '2024-04-01'),
('Divya Rao', 'divya.rao@gmail.com', 'Mumbai', '2024-04-04'),
('Manoj Kumar', 'manoj.kumar@gmail.com', 'Chennai', '2024-04-08'),
('Lavanya S', 'lavanya.s@gmail.com', 'Hyderabad', '2024-04-12');

-- PRODUCTS (20)

INSERT INTO products (product_name, category, price) VALUES
('Wireless Mouse', 'Electronics', 799.00),
('Mechanical Keyboard', 'Electronics', 2499.00),
('Bluetooth Headphones', 'Electronics', 1999.00),
('Smart Watch', 'Electronics', 3999.00),
('USB-C Charger', 'Electronics', 999.00),
('Cotton T-Shirt', 'Fashion', 699.00),
('Running Shoes', 'Fashion', 2999.00),
('Denim Jeans', 'Fashion', 1799.00),
('Hoodie', 'Fashion', 1499.00),
('Sunglasses', 'Fashion', 999.00),
('Water Bottle', 'Home', 499.00),
('Coffee Mug', 'Home', 399.00),
('Bedsheet Set', 'Home', 1299.00),
('LED Lamp', 'Home', 899.00),
('Non-stick Pan', 'Home', 1599.00),
('Notebook Pack', 'Stationery', 299.00),
('Gel Pens Set', 'Stationery', 199.00),
('Sticky Notes', 'Stationery', 149.00),
('Highlighter Set', 'Stationery', 249.00),
('Office File Folder', 'Stationery', 349.00);

-- ORDERS (20)

INSERT INTO orders (user_id, order_date, status, payment_method) VALUES
(1,  '2024-01-10', 'Completed', 'UPI'),
(2,  '2024-01-12', 'Completed', 'Card'),
(3,  '2024-01-15', 'Completed', 'UPI'),
(4,  '2024-01-18', 'Cancelled', 'UPI'),
(5,  '2024-01-22', 'Completed', 'Card'),
(6,  '2024-02-02', 'Completed', 'UPI'),
(7,  '2024-02-05', 'Returned',  'Card'),
(8,  '2024-02-08', 'Completed', 'UPI'),
(9,  '2024-02-12', 'Completed', 'Card'),
(10, '2024-02-18', 'Completed', 'UPI'),
(11, '2024-03-01', 'Completed', 'Card'),
(12, '2024-03-05', 'Cancelled', 'UPI'),
(13, '2024-03-10', 'Completed', 'Card'),
(14, '2024-03-14', 'Completed', 'UPI'),
(15, '2024-03-20', 'Returned',  'Card'),
(16, '2024-04-01', 'Completed', 'UPI'),
(17, '2024-04-05', 'Completed', 'Card'),
(18, '2024-04-10', 'Completed', 'UPI'),
(19, '2024-04-15', 'Completed', 'Card'),
(20, '2024-04-18', 'Completed', 'UPI'),
(1,  '2024-02-15', 'Completed', 'Card'),
(2,  '2024-03-12', 'Completed', 'UPI'),
(3,  '2024-04-02', 'Completed', 'Card'),
(5,  '2024-03-25', 'Completed', 'UPI'),
(6,  '2024-04-12', 'Completed', 'Card'),
(8,  '2024-03-18', 'Completed', 'UPI'),
(10, '2024-04-20', 'Completed', 'UPI'),
(11, '2024-04-25', 'Completed', 'Card');

-- ORDER ITEMS (27)

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  1,  799.00),
(1,  16, 2,  299.00),
(2,  2,  1,  2499.00),
(2,  11, 1,  499.00),
(3,  3,  1,  1999.00),
(4,  6,  1,  699.00),
(5,  7,  1,  2999.00),
(5,  10, 1,  999.00),
(6,  4,  1,  3999.00),
(7,  12, 2,  399.00),
(8,  13, 1,  1299.00),
(8,  18, 1,  149.00),
(9,  5,  2,  999.00),
(10, 14, 1,  899.00),
(10, 17, 2,  199.00),
(11, 8,  1,  1799.00),
(12, 15, 1,  1599.00),
(13, 9,  1,  1499.00),
(13, 19, 1,  249.00),
(14, 20, 2,  349.00),
(15, 11, 1,  499.00),
(16, 2,  1,  2499.00),
(17, 1,  1,  799.00),
(17, 6,  1,  699.00),
(18, 3,  1,  1999.00),
(18, 16, 1,  299.00),
(19, 7,  1,  2999.00),
(20, 4,  1,  3999.00),
(20, 10, 1,  999.00);

-- FINAL CHECK

SELECT
    (SELECT COUNT(*) FROM users) AS users_count,
    (SELECT COUNT(*) FROM products) AS products_count,
    (SELECT COUNT(*) FROM orders) AS orders_count,
    (SELECT COUNT(*) FROM order_items) AS order_items_count;
