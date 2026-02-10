Create database finance_tracker;
USE finance_tracker;
CREATE TABLE Categories(category_id int, category_name TEXT NOT NULL, category_type TEXT NOT NULL);
INSERT INTO Categories(category_name, category_type) VALUES ('SALARY','Income'),('RENT','HOUSE'),('Groceries','HOUSE'),('Fuel','Car'),('Shopping','Expense');
SELECT * FROM Categories WHERE category_id IS NULL;
ALTER TABLE Categories
MODIFY category_id INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (category_id);
CREATE TABLE transactions (
    transaction_id INTEGER PRIMARY KEY,
    transaction_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    category_id INTEGER,
    description TEXT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
ALTER TABLE transactions
MODIFY transaction_id INT NOT NULL AUTO_INCREMENT;

INSERT INTO transactions (transaction_date, amount, category_id, description) VALUES
('2024-02-01', 3000.00, 1, 'Monthly salary'),
('2024-02-03', -50.00, 3, 'Grocery shopping'),
('2024-02-05', -15.00, 5, 'Movie ticket'),
('2024-02-07', -800.00, 2, 'Rent payment'),
('2024-02-12', -30.00, 4, 'Gas for car');

select * FROM transactions;
SELECT SUM(amount) as total_balance
FROM transactions;