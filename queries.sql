USE expense_tracker_db;

-- 1. All expenses with their category name
SELECT
    e.expense_id,
    e.title,
    c.category_name,
    e.amount,
    e.expense_date,
    e.payment_mode
FROM expenses e
JOIN categories c ON e.category_id = c.category_id
ORDER BY e.expense_date;

-- 2. Total spending per category
SELECT
    c.category_name,
    COUNT(e.expense_id) AS transaction_count,
    SUM(e.amount) AS total_spent
FROM categories c
LEFT JOIN expenses e ON c.category_id = e.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_spent DESC;

-- 3. Spending grouped by payment mode (e.g., UPI vs Cash vs Debit Card)
SELECT
    payment_mode,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM expenses
GROUP BY payment_mode
ORDER BY total_amount DESC;

-- 4. Compare actual spending against monthly budget (for 2026-11)
SELECT
    c.category_name,
    b.month_year,
    b.budget_limit,
    COALESCE(SUM(e.amount), 0) AS total_spent,
    (b.budget_limit - COALESCE(SUM(e.amount), 0)) AS remaining_budget
FROM monthly_budgets b
JOIN categories c ON b.category_id = c.category_id
LEFT JOIN expenses e
    ON b.category_id = e.category_id
    AND DATE_FORMAT(e.expense_date, '%Y-%m') = b.month_year
WHERE b.month_year = '2026-11'
GROUP BY c.category_id, c.category_name, b.month_year, b.budget_limit;

-- 5. Categories that crossed their monthly budget in 2026-11
SELECT
    c.category_name,
    b.budget_limit,
    SUM(e.amount) AS total_spent
FROM monthly_budgets b
JOIN categories c ON b.category_id = c.category_id
JOIN expenses e
    ON b.category_id = e.category_id
    AND DATE_FORMAT(e.expense_date, '%Y-%m') = b.month_year
WHERE b.month_year = '2026-11'
GROUP BY c.category_id, c.category_name, b.budget_limit
HAVING SUM(e.amount) > b.budget_limit;

-- 6. View: Monthly category expense summary
CREATE OR REPLACE VIEW vw_monthly_category_summary AS
SELECT
    DATE_FORMAT(e.expense_date, '%Y-%m') AS month_year,
    c.category_name,
    COUNT(e.expense_id) AS total_items,
    SUM(e.amount) AS total_amount
FROM expenses e
JOIN categories c ON e.category_id = c.category_id
GROUP BY DATE_FORMAT(e.expense_date, '%Y-%m'), c.category_name;

SELECT * FROM vw_monthly_category_summary;