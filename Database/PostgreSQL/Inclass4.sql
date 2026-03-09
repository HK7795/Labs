-- Step 1: Create Database
CREATE DATABASE BankDB;

-- Step 2: Create Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    PhoneNumber VARCHAR(15)
);

-- Step 3: Create Accounts Table
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    Balance DECIMAL(10,2) DEFAULT 0.00,
    AccountType VARCHAR(20) CHECK (AccountType IN ('Checking', 'Savings')),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

-- Step 4: Create Transactions Table
CREATE TABLE Transactions (
    TransactionID SERIAL PRIMARY KEY,
    AccountID INT,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(10) CHECK (TransactionType IN ('Deposit', 'Withdraw')),
    TransactionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID) ON DELETE CASCADE
);

-- Insert Customers
INSERT INTO Customers (CustomerID, FullName, Email, PhoneNumber) 
VALUES 
(1, 'Alice Johnson', 'alice@example.com', '555-1111'),
(2, 'Bob Smith', 'bob@example.com', '555-2222'),
(3, 'Charlie Brown', 'charlie@example.com', '555-3333');

-- Insert Accounts
INSERT INTO Accounts (AccountID, CustomerID, Balance, AccountType) 
VALUES 
(101, 1, 5000.00, 'Checking'),
(102, 1, 10000.00, 'Savings'),
(103, 2, 2000.00, 'Checking'),
(104, 3, 3000.00, 'Savings');

-- Insert Transactions
INSERT INTO Transactions (AccountID, Amount, TransactionType) 
VALUES 
(101, 1000.00, 'Deposit'),
(101, 500.00, 'Withdraw'),
(102, 2000.00, 'Deposit'),
(103, 300.00, 'Withdraw');


--1. Update a Customer's Email. Update Bob’s email to bob.smith@bank.com 
UPDATE customers SET email = 'bob.smith@bank.com' WHERE fullname = 'Bob Smith';

--2. Apply Interest to Savings Accounts. Increase the balance of all Savings accounts by 5% as an interest adjustment.
UPDATE accounts SET balance = (balance + ((balance * 5)/100)) WHERE accounttype = 'Savings';

--3. Delete a Customer and Observe Effects . Delete Charlie Brown (CustomerID = 3) from the database. If ON DELETE CASCADE is not enabled, what error would occur?
DELETE FROM customers WHERE customerid = 3;
--If ON DELETE CASCADE is not enabled, it would have shown the foreign key constraint error.

--4. Prevent Overdrafts on Withdrawals Attempt to withdraw $5000 from Bob’s Checking Account (AccountID = 103) (but he only has $2000). Observe: What happens to the balance? Does the transaction succeed or fail?
--ANS: the query will although run but the account will get into negative and to prevent this, first we have to run the query below:
UPDATE accounts SET balance = balance - 5000 WHERE accountid = 103 AND balance >= 5000;

--5. Transfer Money Between Accounts Using Transactions. Transfer $1000 from Alice’s Checking Account (101) to her Savings Account (102)  using a transaction.  Verify: Check both balances after completing the transaction. What happens if you ROLLBACK instead of COMMIT?
START TRANSACTION;
UPDATE accounts SET balance = balance - 1000 WHERE accountid = 101;
UPDATE accounts SET balance = balance + 1000 WHERE accountid = 102;
COMMIT; 
-- IF we have used ROLLBACK, Then the changes will be reverted to previous amounts and no changes will be there in the tables.

--6. Rollback a Failed Transaction  Attempt to withdraw $6000 from Alice’s Checking Account (101) (she only has $5000).  Requirement: Use a transaction that rolls back if the withdrawal is not possible.
START TRANSACTION;
UPDATE accounts SET balance = balance - 6000 WHERE accountid = 101 AND balance >= 6000;
IF ROW_COUNT() = 0 THEN
  ROLLBACK; 
ELSE
  COMMIT;

--7. . Explore Foreign Key Constraints  delete Alice (CustomerID = 1) from the database. Observe:  Are you able to delete her?  What prevents the deletion? Modify: What steps can you take to delete a customer while ensuring account records are handled properly? 
DELETE FROM customers WHERE customerid = 1;
-- I am able to delete it.
