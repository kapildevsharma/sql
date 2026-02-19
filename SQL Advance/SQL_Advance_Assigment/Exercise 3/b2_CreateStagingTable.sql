-- b. Design an SSIS package that performs real-time data integration by capturing changes in the Sales.SalesOrderHeader table using Change Data Capture (CDC) and loading the changes into a Staging.SalesOrderChanges table.
	 -- Before creating Staging Table for CDC, open the b1_EnableCDC.sql file and run script for enabling CDC(Change Data Capture)
	
	USE AdventureWorks2025;
	GO 
	
	-- select * from Sales.SalesOrderHeader

-- Step 1. Create Staging Table for CDC 	
	-- Create Staging schema if not exists
	IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Staging')
		EXEC('CREATE SCHEMA Staging');
	GO
	
	-- DROP TABLE Staging.SalesOrderChanges
	-- Create CDC Staging Table
	IF OBJECT_ID('Staging.SalesOrderChanges', 'U') IS NULL
	BEGIN
		CREATE TABLE Staging.SalesOrderChanges
		(
			SalesOrderID INT NOT NULL,
			RevisionNumber TINYINT NOT NULL,
			OrderDate DATETIME NOT NULL,
			DueDate DATETIME NOT NULL,
			ShipDate DATETIME NULL,
			Status TINYINT NOT NULL,
			OnlineOrderFlag BIT NOT NULL,
			SalesOrderNumber NVARCHAR(25) NOT NULL,
			PurchaseOrderNumber NVARCHAR(25) NULL,
			AccountNumber NVARCHAR(15) NULL,
			CustomerID INT NOT NULL,
			SalesPersonID INT NULL,
			TerritoryID INT NULL,
			BillToAddressID INT NOT NULL,
			ShipToAddressID INT NOT NULL,
			ShipMethodID INT NOT NULL,
			CreditCardID INT NULL,
			CreditCardApprovalCode VARCHAR(15) NULL,
			CurrencyRateID INT NULL,
			SubTotal MONEY NOT NULL,
			TaxAmt MONEY NOT NULL,
			Freight MONEY NOT NULL,
			TotalDue MONEY NOT NULL,
			Comment NVARCHAR(128) NULL,
			rowguid UNIQUEIDENTIFIER NOT NULL,
			ModifiedDate DATETIME NOT NULL,
			 ChangeOperation CHAR(1),  -- 'I', 'U', 'D'
    		 ChangeDate DATETIME DEFAULT GETDATE()
		);
	END
	GO
	

