
--SWITCH TO DATABASE
USE Asian_Fashion
go
--INSERT RECORDS IN THE CORRECT ORDER, BASED ON DEPENDENCIES (PARENT BEFORE CHILD)
/* SELECT * FROM Customers */

-- Membership
INSERT INTO Membership
VALUES(2001, 1000.36),
      (2002, 1175.36),
      (2003, 5365.12),
	  (2004, 1000.50),
	  (2005, 896.20),
	  (2006, 958.21),
	  (2007, 455.02),
	  (2008, 5861.04),
	  (2009, 5426.30),
	  (2010, 5452.32)
--Customers
INSERT INTO Customers
VALUES (1001, 2001,'John','Conklin','6121231234', '6121231234@gmail.com', '12341 Main Street','Phoenix', 'AZ', '85083')
INSERT INTO Customers
VALUES  (1002,2002,'Jason','Cook','6121231235', '6121231235@gmail.com','12342 Main Street', 'Phoenix', 'AZ', '85083'),
		(1003,2003,'Jenny','Conlin','6121231236', '6121231236@gmail.com','12343 Main Street','Phoenix', 'AZ', '85083'),
		(1004,2004,'Ann','Smith', '6121231237','6121231237@gmail.com','12344 Main Street', 'Phoenix', 'AZ', '85083'),
		(1005,2005,'Chelsea','Jin','6121231238','6121231238@gmail.com','12345 Main Street', 'Phoenix', 'AZ', '85083'),
		(1006,2006,'Fena','Lin','6121231239','6121231239@gmail.com', '12346 Main Street', 'Phoenix', 'AZ', '85083'),
		(1007,2007,'Timothy','Lee','6121231240', '6121231240@gmail.com','12347 Main Street', 'Phoenix', 'AZ', '85083'),
		(1008,2008,'Jacqueline','Qi','6121231241','6121231241@gmail.com', '12348 Main Street',  'Phoenix', 'AZ', '85083'),
		(1009,2009,'Jesssica','Qi', '6121231242','6121231242@gmail.com','12349 Main Street', 'Phoenix', 'AZ', '85083'),
		(1010,2010,'Roma','Abdullahi', '6121231243','6121231243@gmail.com','12350 Main Street', 'Phoenix', 'AZ', '85083'),
		(1011,NULL,'Savona','Ankrum', '6121231244','6121231244@gmail.com','12351 Main Street',  'Phoenix', 'AZ', '85083'),
		(1012,NULL,'Leo','Campbell', '6121231245','6121231245@gmail.com','12352 Main Street', 'Phoenix', 'AZ', '85083'),
		(1013,NULL,'Mabel','Curtin','6121231246', '6121231246@gmail.com','12353 Main Street', 'Phoenix', 'AZ', '85083'),
		(1014,NULL,'Lena','Felder', '6121231247','6121231247@gmail.com','12354 Main Street', 'Phoenix', 'AZ', '85083'),
		(1015,NULL,'Owen','Green','6121231248','6121231248@gmail.com','12355 Main Street',  'Phoenix', 'AZ', '85083'),
		(1016,NULL,'Olin','Hadler','6121231249','61212312349@gmail.com','12356 Main Street', 'Phoenix', 'AZ', '85083'),
		(1017,NULL,'Bella','Jafar',NULL,'6121231250@gmail.com','12357 Main Street', 'Phoenix', 'AZ','85083'),
		(1018,NULL,'Marty','Kleva',NULL,'6121231251@gmail.com','12358 Main Street', 'Phoenix', 'AZ','85083'),
		(1019,NULL,'Kirin','Kneen',NULL,'61212312352@gmail.com','12359 Main Street', 'Phoenix', 'AZ','85083'),
		(1020,NULL,'Lily','Lewis',NULL,'6121231253@gmail.com','12360 Main Street', 'Phoenix', 'AZ','85083')


-- Orders
INSERT INTO Orders
VALUES (0001,'04/11/2021', 245.55, 1.22, 1001)
INSERT INTO Orders
VALUES (0002, '11/11/2021', 245.22, 1.22,1002)
INSERT INTO Orders
VALUES (0003,'11/12/2021', 445.55, 2.32, 1003)
INSERT INTO Orders
VALUES (0004, '11/12/2021', 146.55, 0.85,1004)
INSERT INTO Orders
VALUES (0005, '11/13/2021', 25.55, 0.06,1005)
INSERT INTO Orders
VALUES (0006, '11/13/2021', 2435.55, 10.36,1006)

-- SELECT * FROM Orders
--Products
INSERT INTO Products
VALUES (5000, 'Woman Top-A', 'Woman Clothes', NULL,23.55, 400, 600)
INSERT INTO Products
VALUES (5002, 'Woman Top-B', 'Woman Clothes', NULL,24.55, 400, 600)
INSERT INTO Products
VALUES (5003, 'Woman Top-C', 'Woman Clothes', NULL,34.55,  400, 600)
INSERT INTO Products
VALUES (5004, 'Woman Top-D', 'Woman Clothes', NULL,39.55,  400, 600)
INSERT INTO Products
VALUES (5005, 'Handbag-A', 'Handbags',NULL, 90, 400, 600)
INSERT INTO Products
VALUES (5006, 'Handbag-B', 'Handbags',  NULL,120, 400, 600)
INSERT INTO Products
VALUES (5007, 'Handbag-C', 'Handbags', NULL,210, 400, 600)
INSERT INTO Products
VALUES (5008, 'Necklace', 'Accessory',NULL,92, 400, 600)

-- StoreLocations
INSERT INTO StoreLocations
VALUES(100, '1 Main Street',  'Phoenix', 'AZ', '85083' ),
      (200, '2 Main Street',  'Phoenix', 'AZ', '85083' )

-- Store
INSERT INTO Store
VALUES (6000, 'Asian Fashion 1',100 ,'Mon.-Fri. 9-5, Sat.9-1'),
		(6001, 'Asian Fashion 2',200 ,'Mon.-Fri. 9-5, Sat.9-1')




--OrderLine
INSERT INTO OrderLine
VALUES (3000, 0001, 5000, 6000,  1, 45.66),
		(3001, 0005, 5003, 6000, 1, 34.00),
		(3002, 0003, 5002, 6001, 1, 134.45)

INSERT INTO OrderLine
VALUES (3003, 0004, 5007, 6001, 1, 34.66)
		-- SELECT * FROM OrderLine



-- SELECT * FROM [dbo].[Categories]	

/* UPDATE AND DELETE CODE BELOW*/

UPDATE Customers
SET City = 'Tempe'
WHERE CustomerID = 1007
SELECT * FROM Customers

UPDATE Customers
SET Address1 = 'Apt 123'
WHERE CustomerID = 1007
SELECT * FROM Customers

--  SELECT * FROM Customers

UPDATE Products
SET ProductPrice = 567.00 
WHERE ProductID = 5005
SELECT * FROM Products

-- SELECT * FROM Product

--To delete a parent record in which there is one or more related child records, the child records
--must be deleted first before the parent

--delete transactions that need to be deleted from tblstores based on StoreID = 6000
BEGIN TRAN
DELETE FROM OrderLine
WHERE StoreID = 6000

DELETE  FROM Store
WHERE StoreID = 6000
COMMIT TRAN;

SELECT * FROM OrderLine;

--delete store from tblstores based on StoreID (USING A TRANSACTION WITH ERROR HANDLER)
BEGIN TRAN

DELETE  FROM Store
where StoreName = 'Asian Fashion 1'

    IF (@@ERROR <> 0) BEGIN
        PRINT 'Unexpected error occurred!'
        ROLLBACK TRAN  
    END
COMMIT TRAN;
SELECT * FROM Store;


--Minimum of 3 of your own data manipulation language (DML) scripts
--Top 5 Order Total for each day 
SELECT * 
FROM Orders
GROUP BY OrderDate
ORDER BY OrderTotal DESC
TOP 5£»
--ProductID sold quantity > 3
SELECT ProductID, OrderQuantity 
FROM OrderLine
GROUP BY ProductID
HAVING COUNT(OrderID)>3
--Join (StoreName, City) from tblStore and (States, ZipCode) from StoreLocations based on LocationID
SELECT StoreName, City
FROM Store 
JOIN States, ZipCode
ON Store.LocationID = StoreLocations.LocationID
WHERE StoreName = 'Asian Fashion 1'
