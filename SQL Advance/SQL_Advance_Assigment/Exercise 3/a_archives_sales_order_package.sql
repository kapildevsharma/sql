-- a. Design an SSIS package that extracts sales order data older than 1 year from the Sales.SalesOrderHeader table and archives it into a new table Archive.SalesOrderHistory. The package should handle the extraction, transformation (if needed), and loading (ETL) process.	

	USE AdventureWorks2025;
	GO

	CREATE SCHEMA Archive;
	GO
    
    -- Step 1: Create archive table if not exists
    IF OBJECT_ID('Archive.SalesOrderHistory', 'U') IS NULL
    BEGIN
        -- Create Archive. SalesOrderHistory table same as Sales.SalesOrderHeader add on ArchiveDate column
        CREATE TABLE Archive.SalesOrderHistory
        (
            SalesOrderID INT NOT NULL PRIMARY KEY,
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
            ArchiveDate DATETIME NOT NULL DEFAULT GETDATE() -- Archive date column with default value
        );
    END
    GO

	-- Step 2: Check number of records eligible for archive 
 --   SELECT COUNT(*) AS RecordsToArchive
 --   FROM Sales.SalesOrderHeader
 --   WHERE OrderDate < DATEADD(YEAR, -3, GETDATE());
 --   GO

	-- Step 3: Insert old sales orders (older than 1 year) into archive
 --   INSERT INTO Archive.SalesOrderHistory
--	SELECT *, GETDATE() as ArchiveDate FROM Sales.SalesOrderHeader
--	WHERE OrderDate < DATEADD(YEAR, -3, GETDATE());
 --   GO

    -- Verify the record in archive table
    SELECT * FROM Archive.SalesOrderHistory order by ArchiveDate desc;
    GO

    -- Optional Step 4: Delete archived rows from original table
 --   DELETE FROM Sales.SalesOrderHeader WHERE OrderDate < DATEADD(YEAR, -1, GETDATE());
 --   GO
