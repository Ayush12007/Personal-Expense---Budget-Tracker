CREATE DATABASE expense_tracker_db;
USE expense_tracker_db;

-- Table 1: Expense Categories
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL UNIQUE
);

-- Table 2: Expenses
CREATE TABLE expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    expense_date DATE NOT NULL,
    payment_mode VARCHAR(30) NOT NULL,
    CONSTRAINT fk_expense_category FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

-- Table 3: Monthly Budgets per Category
CREATE TABLE monthly_budgets (
    budget_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    month_year VARCHAR(7) NOT NULL, -- Format: YYYY-MM
    budget_limit DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_budget_category FOREIGN KEY (category_id)
        REFERENCES categories(category_id),
    CONSTRAINT uq_category_month UNIQUE (category_id, month_year)
);