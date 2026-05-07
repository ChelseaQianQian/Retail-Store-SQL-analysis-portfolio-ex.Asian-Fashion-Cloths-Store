/* Switch to master database to create your new one */
USE master
GO

--CHECK TO SEE IF DATABASE EXISTS AND IF SO, DROP AND RECREATE DATABASE
--CHANGE NAME TO YOUR STORE NAME, NO SPACES, BUT YOU CAN USE UNDERSCORES

IF EXISTS(SELECT name FROM sys.databases
 WHERE name = 'Asian_Fashion')
DROP DATABASE Asian_Fashion

GO

CREATE DATABASE Asian_Fashion


--SWITCH TO DATABASE
USE Asian_Fashion

GO

/* ---------------------------CREATE ALL TABLES---------------------------------*/
/*----------TABLE NAMES SHOULD NOT HAVE SPACES IN THEM FOR EASE IN REPORTING-----*/

CREATE TABLE Membership(
MembershipID int NOT NULL PRIMARY KEY,            
MemTotalPurchase Decimal(10,2) NOT NULL
);

CREATE TABLE Customers
(
CustomerID int NOT NULL PRIMARY KEY,  
MembershipID int NULL,                           --FK
FirstName varchar(30) NOT NULL,
LastName varchar(30) NOT NULL,
Phone Varchar(20) NULL,
Email varchar(100) NOT NULL,
Address1 varchar(80) NOT NULL,
City varchar(max) NOT NULL,
States char(2) NOT NULL,
ZipCode varchar(5) NOT NULL
);
	
	

-- SELECT * FROM Customers
-- DROP TABLE Customers
-- TRUNCATE TABLE Customers
-- DELETE FROM Customers


CREATE TABLE Orders
(
OrderID int NOT NULL PRIMARY KEY,
OrderDate Date NOT NULL,
OrderTotal Decimal(10,2) NOT NULL,
TotalTax Decimal(5,2) Null,
CustomerID int NOT NULL,            --FK
);



CREATE TABLE Products
(
ProductID int NOT NULL PRIMARY KEY,
ProductName Varchar(50) NOT NULL,
ProductCategory varchar(20) NOT NULL,
ProductDescription Varchar(max) NULL,
ProductPrice Decimal(9,2) NOT NULL,
ReorderQuantity int NOT NULL,
AvailableInventory int NOT NULL
);

-- DROP TABLE Product

CREATE TABLE StoreLocations
(
LocationID INT NOT NULL PRIMARY KEY,
Address1 Varchar(150) NOT NULL,
City Varchar(50) NOT NULL,
States Char(2) NOT NULL,
ZipCode Char(5) NOT NULL
);

CREATE TABLE Store
(
StoreID int NOT NULL PRIMARY KEY,
StoreName varchar(50) NOT NULL,
LocationID Int NOT NULL,           --FK
OpenTime Varchar(100)
);



CREATE TABLE OrderLine(
OrderLineID Int NOT NULL PRIMARY KEY,
OrderID int NOT NULL,               --FK
ProductID int NOT NULL,             --FK
StoreID int NOT NULL,               --FK
OrderQuantity int NOT NULL,
ProductPrice Decimal (7,2) NOT NULL
);

/*----------RUN SOME ALTER TALBE STATEMENTS TO SET THE FOREIGN KEY REFERENCES-----*/
/* ------------------------------ALTER TABLES------------------------------------*/
/* YOU CAN RUN THIS CODE AFTER INSERTING DATA INTO YOUR TABLES */

-- Customers
ALTER TABLE Customers
ADD CONSTRAINT FK_Customers_MembershipID
FOREIGN KEY (MembershipID) REFERENCES Membership(MembershipID);



--Orders
ALTER TABLE Orders
ADD CONSTRAINT FK_Orders_CustomerID
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);


--OrderLine
ALTER TABLE OrderLine
ADD CONSTRAINT FK_OrderLine_OrderID
FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)

ALTER TABLE OrderLine
ADD CONSTRAINT FK_OrderLine_ProductID
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)

ALTER TABLE OrderLine
ADD CONSTRAINT FK_OrderLine_StoreID
FOREIGN KEY (StoreID) REFERENCES Store(StoreID)

--Store
ALTER TABLE Store
ADD CONSTRAINT FK_Store_LocationID
FOREIGN KEY (LocationID) REFERENCES StoreLocations(LocationID)


/* DROP ALL TABLES IF NEEDED */
/*
--DROP CONSTRAINTS BEFORE YOU CAN DROP TABLE
ALTER TABLE Orders DROP CONSTRAINT FK_Order_CustID;
ALTER TABLE tblCustomers DROP CONSTRAINT FK_CountryID;
ALTER TABLE tblCustomers DROP CONSTRAINT FK_RegionID;
ALTER TABLE tblCustomers DROP CONSTRAINT FK_CountryID
ALTER TABLE tblCustAddress DROP CONSTRAINT FK_CustID;
ALTER TABLE tblOrders DROP CONSTRAINT FK_CustID;

--DROP ALL TABLES
DROP TABLE [dbo].[tblCountry]
DROP TABLE [dbo].[tblCustAddress]
DROP TABLE [dbo].[tblCustomers]
DROP TABLE [dbo].[tblOrders]
DROP TABLE [dbo].[tblProducts]
DROP TABLE [dbo].[tblRegion]
*/




