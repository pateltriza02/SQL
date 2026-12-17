-- Create Database
CREATE DATABASE bank_db;

USE bank_db;

-- 1. Create Accounts Table
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50) NOT NULL,
    balance DECIMAL(10,2) NOT NULL
);

-- Insert Sample Records
INSERT INTO accounts VALUES
(101, 'Amit', 10000),
(102, 'Rahul', 5000),
(103, 'Priya', 8000);


-- 2. START A TRANSACTION
START TRANSACTION;

-- 3. Insert Record into Accounts
INSERT INTO accounts
VALUES (104, 'Neha', 7000);

-- Check Records
SELECT * FROM accounts;

-- 4. ROLLBACK CHANGES
ROLLBACK;

-- Check Records After Rollback
SELECT * FROM accounts;


-- 5. COMMIT VALID TRANSACTION
START TRANSACTION;

INSERT INTO accounts
VALUES (105, 'Karan', 6000);

COMMIT;

-- Check Records After Commit
SELECT * FROM accounts;


-- 6. DEMONSTRATE MONEY TRANSFER
-- Transfer Rs. 2000 from Amit to Rahul

START TRANSACTION;

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 101
AND balance >= 2000;

UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 102;

-- Check Updated Balances
SELECT * FROM accounts;

-- Save Transaction
COMMIT;

-- Final Account Balances
SELECT * FROM accounts;