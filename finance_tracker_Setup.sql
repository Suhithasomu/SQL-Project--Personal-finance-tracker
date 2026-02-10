CREATE DATABASE finance_tracker;
USE finance_tracker;

-- Create Categories Table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL,
    category_type VARCHAR(10) NOT NULL
);

-- Create Transactions Table
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    category_id INT,
    description VARCHAR(200),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Insert Sample Categories
INSERT INTO categories (category_name, category_type) VALUES
('Salary', 'Income'),
('Freelance', 'Income'),
('Food', 'Expense'),
('Transportation', 'Expense'),
('Entertainment', 'Expense'),
('Rent', 'Expense'),
('Shopping', 'Expense'),
('Utilities', 'Expense');

-- Insert Sample Transactions
INSERT INTO transactions (transaction_date, amount, category_id, description) VALUES
('2024-02-01', 3000.00, 1, 'Monthly salary from PayScale'),
('2024-02-03', -50.00, 3, 'Grocery shopping'),
('2024-02-05', -15.00, 5, 'Movie ticket'),
('2024-02-07', -800.00, 6, 'Monthly rent payment'),
('2024-02-10', 500.00, 2, 'Freelance data analysis project'),
('2024-02-12', -30.00, 4, 'Gas for car'),
('2024-02-15', -100.00, 7, 'Shopping at Target'),
('2024-02-18', -45.00, 3, 'Dinner with friends'),
('2024-02-20', -75.00, 8, 'Electricity bill');
