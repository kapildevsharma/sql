-- b. Consider denormalizing parts of the schema to improve performance for reporting or frequent queries. For instance, add summary columns to the SalesOrderHeader table to speed up common aggregate queries.

	USE SalesMarketingDB
	GO

	-- Trigger for Insert, Update, Delete on SalesOrderDetail
	CREATE OR ALTER TRIGGER dbo.trg_UpdateOrderSummary
	ON dbo.SalesOrderDetail
	AFTER INSERT, UPDATE, DELETE
	AS
	BEGIN
		SET NOCOUNT ON;

		-- Update TotalQuantity and TotalAmount for affected SalesOrders
		UPDATE soh 
		SET 
			TotalQuantity = ISNULL(sod.TotalQty, 0),
			TotalOrderAmount = ISNULL(sod.TotalAmt, 0)
		FROM  dbo.SalesOrderHeader soh
		INNER JOIN (
			SELECT SalesOrderID, 
			SUM(Quantity) AS TotalQty, 
			SUM(Quantity * UnitPrice) AS TotalAmt
			FROM SalesOrderDetail GROUP BY SalesOrderID
		) sod
		ON soh.SalesOrderID = sod.SalesOrderID;
	END
	GO

	CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_OrderDate
	ON dbo.SalesOrderHeader (OrderDate)
	INCLUDE (TotalOrderAmount, TotalQuantity);

	CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_Product
	ON dbo.SalesOrderDetail (ProductID);

	CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_Order
	ON dbo.SalesOrderDetail (SalesOrderID);
	GO

	-- insert few record in SalesOrderDetails 
	INSERT INTO dbo.Product (ProductName, ProductCategory, UnitPrice)
	VALUES 
	('Laptop', 'Electronics', 75000.00),
	('Office Chair', 'Furniture', 8500.00);
	GO

		INSERT INTO dbo.Product (ProductName, ProductCategory, UnitPrice)
	VALUES 
	('Mobile', 'Electronics', 70000.00);
	GO


	INSERT INTO dbo.Customer (FirstName, LastName, Email, Phone, City, Country)
	VALUES ('Kap', 'Test', 'kapil@nagarro.com', '9876546210', 'NIODA', 'India'),
	('Test', 'Code', 'test@email.com', '9123456780', 'Mumbai', 'India');
	GO

	INSERT INTO dbo.MarketingCampaign 
	(CampaignName, StartDate, EndDate, BudgetAmount, Description)
	VALUES 
	('New Year Sale', '2026-01-25', '2026-01-31', 50000.00, 'New year  campaign'),
	('Summer Bonanza', '2026-04-01', '2026-04-30', 300000.00, 'Summer season discounts');
	GO

	INSERT INTO dbo.SalesOrderHeader 
	(OrderDate, CustomerID, CampaignID, OrderStatus)
	VALUES 
	(SYSDATETIME(), 4, 3, 'Confirmed'),
	(SYSDATETIME(), 2, 2, 'Pending');
	GO

	INSERT INTO SalesOrderDetail
	(SalesOrderID, ProductID, Quantity, UnitPrice) VALUES
	(1, 1, 1, 75000.00),
	(2, 2, 2, 8500.00);
	GO

	INSERT INTO SalesOrderDetail
	(SalesOrderID, ProductID, Quantity, UnitPrice) VALUES
	(1, 2, 2, 5000.00);
	GO

	-- Verify data in newly added columm in this table 
	SELECT * FROM SalesOrderHeader;
	GO
