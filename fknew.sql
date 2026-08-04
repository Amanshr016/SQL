use bankingdb;

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);
CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

SELECT * FROM Accounts;

SELECT * FROM customers;

DESC Accounts;

DESC Transactions;

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches (
    AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE customers
ADD DOB DATE;

DESC customers;

ALTER TABLE customers
MODIFY FirstName VARCHAR(100);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Accounts
ADD Customer_id INT;

SELECT * FROM Accounts;

ALTER TABLE Accounts
add constraint foreign KEY(Customer_id)
REFERENCES Customers(Customer_id);

SELECT * FROM customers;

DESC Customers;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

SELECT CustomerID, COUNT(*)
FROM Customers
GROUP BY CustomerID
HAVING COUNT(*) > 1;

SELECT *
FROM Customers
WHERE CustomerID = 1;

UPDATE Customers
SET CustomerID = 2
WHERE FirstName = 'Sumit';

UPDATE Customers
SET CustomerID = 3
WHERE FirstName = 'Aman'
AND Email = 'aman@gmail.com';