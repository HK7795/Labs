
 inClass 4: Database Updates, Deletions, and Transactions

QUESTIONS:
1.	Update a Customer's Email. Update Bob’s email to bob.smith@bank.com
UPDATE Customer
SET Email = 'bob.smith@bank.com'
WHERE FullName = 'Bob Smith';


2.	Apply Interest to Savings Accounts 
Increase the balance of all Savings accounts by 5% as an interest adjustment.
UPDATE Account
SET Balance = Balance * 1.05
WHERE AccountType = 'Savings';


3.	Delete a Customer and Observe Effects 
Delete Charlie Brown (CustomerID = 3) from the database. 
If ON DELETE CASCADE is not enabled, what error would occur? 
DELETE FROM Customer WHERE CustomerID = 3;
-- If ON DELETE CASCADE is not enabled, it will raise a foreign key constraint error if Charlie has accounts.
4. Prevent Overdrafts on Withdrawals . Attempt to withdraw $5000 from Bob’s Checking Account (AccountID = 103) (but he only has $2000). Observe: What happens to the balance? Does the transaction succeed or fail? Modify: Write a query that prevents overdrafts.
UPDATE Account
SET Balance = Balance - 5000
WHERE AccountID = 103 AND Balance >= 5000;

5.Transfer Money Between Accounts Using Transactions. Transfer $1000 from Alice’s Checking Account (101) to her Savings Account (102) using a transaction. Verify: Check both balances after completing the transaction. What happens if you ROLLBACK instead of COMMIT? 
START TRANSACTION;
UPDATE Account SET Balance = Balance - 1000 WHERE AccountID = 101; --Deduct from Checking
UPDATE Account SET Balance = Balance + 1000 WHERE AccountID = 102; -- Add to Savings
COMMIT; -- Use ROLLBACK instead of COMMIT to reverse changes 

6. Rollback a Failed Transaction. Attempt to withdraw $6000 from Alice’s Checking Account (101) (she only has $5000). Requirement: Use a transaction that rolls back if the withdrawal is not possible. 
START TRANSACTION;
UPDATE Account SET Balance = Balance - 6000 WHERE AccountID = 101 AND Balance >= 6000;
IF ROW_COUNT() = 0 THEN
  ROLLBACK; -- Rollback if withdrawal fails
ELSE
  COMMIT;
END IF;

7. Explore Foreign Key Constraints. delete Alice (CustomerID = 1) from the database. Observe: Are you able to delete her? What prevents the deletion? Modify: What steps can you take to delete a customer while ensuring account records are handled properly? 
DELETE FROM Customer WHERE CustomerID = 1;
-- If prevented due to foreign key constraints, we must delete related account records first:
DELETE FROM Account WHERE CustomerID = 1;
DELETE FROM Customer WHERE CustomerID = 1;

	






