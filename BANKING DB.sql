SELECT * FROM bankingdb.customers;
use bankingdb;
CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);
desc customers;

create table Accounts (
AccountID int,
Accounttype varchar (20),
balance decimal(10,2)
);

desc Accounts;

create table transaction (
transactionID int,
transcationdate DATE,
Amount decimal(10,2),
transcationtype varchar (20)
);

desc transaction;

create table branches ( 
branchID int,
branchname varchar(100),
branchadderss varchar(200),
branchphone varchar(15)
);
desc branches;

create table AccountBranches (
Assignmentdate date
);

desc accountBranches;

create table Loans (
LoanID int,
LoanAmount decimal(10,2),
InterestRate decimal (5,2),
Startdate date,
enddate date
);

desc Loans;

alter table customers 
add dateofbirth date;

alter table customers
modify phone varchar (20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

drop table AccountBranches;

ALTER TABLE customers
ADD primary key (customerID);

show table status
alter TABLE Accounts
add CustomerID int;

alter table Accounts
add constraint FK_Accounts_Customer
foreign key (CustomerID)
references Customer (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

select * from Accounts;

create table DEPARTMENT
(DEPARTMENT_ID INT primary KEY,
DEPRATMENT_NAME VARCHAR (100)
);

create table employee
(
ID INT primary KEY,
NAME VARCHAR (100),
DEPARTMENT_ID int,
foreign key (DEPARTMENT_ID)
references DEPARTMENT (DEPARTMENT_ID)
);

alter TABLE Customers 
modify firstname varchar(50) not null;

alter table Customers 
add constraint uq_Email unique (Email);

desc Customers





