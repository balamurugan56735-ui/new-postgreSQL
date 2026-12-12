CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(50),
    balance NUMERIC(10,2)
);
INSERT INTO bank_accounts
VALUES
(1, 'Bala', 10000),
(2, 'Ravi', 5000);
SELECT * FROM bank_accounts;
BEGIN;

UPDATE bank_accounts
SET balance = balance - 2000
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 2000
WHERE account_id = 2;

COMMIT;
SELECT * FROM bank_accounts;
BEGIN;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 1000
WHERE account_id = 2;

ROLLBACK;
SELECT * FROM bank_accounts; 
INSERT INTO bank_accounts
(account_id, account_name, balance)
VALUES
(3, 'Kumar', 8000),
(4, 'Arun', 12000),
(5, 'Priya', 15000),
(6, 'Suresh', 6000),
(7, 'Divya', 20000),
(8, 'Karthik', 9500),
(9, 'Manoj', 11000),
(10, 'Deepa', 18000);
SELECT * FROM bank_accounts
ORDER BY account_id;
SELECT * FROM bank_accounts; 
