CREATE DATABASE bank_enterprise;
USE bank_enterprise;
CREATE TABLE Branch (
    branch_name VARCHAR(50) PRIMARY KEY,
    branch_city VARCHAR(50) NOT NULL,
    assets DECIMAL(15, 2) NOT NULL CHECK (assets >= 0)
);

CREATE TABLE Customer (
    customer_name VARCHAR(50) PRIMARY KEY,
    customer_street VARCHAR(50) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

CREATE TABLE Account (
    account_number VARCHAR(20) PRIMARY KEY,
    branch_name VARCHAR(50) NOT NULL,
    balance DECIMAL(15, 2) NOT NULL CHECK (balance >= 0),
    CONSTRAINT fk_account_branch FOREIGN KEY (branch_name)
        REFERENCES Branch(branch_name) ON DELETE RESTRICT
);

CREATE TABLE Depositor (
    customer_name VARCHAR(50) NOT NULL,
    account_number VARCHAR(20) NOT NULL,
    PRIMARY KEY (customer_name, account_number),
    CONSTRAINT fk_depositor_customer FOREIGN KEY (customer_name)
        REFERENCES Customer(customer_name) ON DELETE CASCADE,
    CONSTRAINT fk_depositor_account FOREIGN KEY (account_number)
        REFERENCES Account(account_number) ON DELETE CASCADE
);

CREATE TABLE Loan (
    loan_number VARCHAR(20) PRIMARY KEY,
    branch_name VARCHAR(50) NOT NULL,
    amount DECIMAL(15, 2) NOT NULL CHECK (amount >= 0),
    CONSTRAINT fk_loan_branch FOREIGN KEY (branch_name)
        REFERENCES Branch(branch_name) ON DELETE RESTRICT
);
INSERT INTO Branch VALUES
('SBI_Res', 'Blr', 50000000),
('SBI_MG', 'Blr', 75000000),
('HDFC_CP', 'Del', 90000000),
('ICICI_B', 'Mum', 120000000),
('SBI_Jay', 'Blr', 30000000);

INSERT INTO Customer VALUES
('Rahul', '100Ft', 'Blr'),
('Priya', 'MGRd', 'Blr'),
('Amit', 'ParkSt', 'Kol'),
('Sneha', 'Bandra', 'Mum'),
('Vikram', 'CP', 'Del');

INSERT INTO Account VALUES
('A1', 'SBI_Res', 150000),
('A2', 'SBI_Res', 85000),
('A3', 'SBI_MG', 210000),
('A4', 'ICICI_B', 50000),
('A5', 'HDFC_CP', 340000);

INSERT INTO Depositor VALUES
('Rahul', 'A1'),
('Rahul', 'A2'),
('Priya', 'A3'),
('Sneha', 'A4'),
('Vikram', 'A5');

INSERT INTO Loan VALUES
('L1', 'SBI_Res', 500000),
('L2', 'SBI_Res', 1200000),
('L3', 'SBI_MG', 2500000),
('L4', 'HDFC_CP', 1800000),
('L5', 'ICICI_B', 3000000);
SELECT
    branch_name,
    (assets / 100000.0) AS "assets in lakhs"
FROM Branch;
SELECT d.customer_name, a.branch_name
FROM Depositor d, Account a
WHERE d.account_number = a.account_number
GROUP BY d.customer_name, a.branch_name
HAVING COUNT(*) >= 2;
CREATE VIEW Branch_Loan_Summary AS
SELECT b.branch_name, SUM(l.amount) AS total_loan
FROM Branch b, Loan l
WHERE b.branch_name = l.branch_name
GROUP BY b.branch_name;
select * from Branch;
select * from Customer;
select * from Account;
select * from Depositor;
select * from Loan;
SELECT * FROM Branch_Loan_Summary; 
