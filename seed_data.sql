USE expense_tracker_db;

INSERT INTO categories (category_name) VALUES
('Food & Dining'),
('Travel & Commute'),
('Bills & Utilities'),
('Shopping'),
('Study & Books');

INSERT INTO expenses (category_id, title, amount, expense_date, payment_mode) VALUES
(1, 'Lunch at mess/canteen', 180.00, '2026-11-02', 'UPI'),
(1, 'Dinner with friends', 650.00, '2026-11-06', 'UPI'),
(1, 'Groceries & snacks', 1200.00, '2026-11-12', 'Debit Card'),
(2, 'Metro & bus pass', 500.00, '2026-11-01', 'UPI'),
(2, 'Auto ride to station', 220.00, '2026-11-09', 'Cash'),
(3, 'Mobile recharge', 299.00, '2026-11-04', 'UPI'),
(3, 'Electricity share', 850.00, '2026-11-15', 'UPI'),
(4, 'T-shirt & socks', 950.00, '2026-11-10', 'Debit Card'),
(5, 'Exam reference book', 550.00, '2026-11-07', 'UPI');

INSERT INTO monthly_budgets (category_id, month_year, budget_limit) VALUES
(1, '2026-11', 2000.00),
(2, '2026-11', 1000.00),
(3, '2026-11', 1200.00),
(4, '2026-11', 800.00),
(5, '2026-11', 1000.00);