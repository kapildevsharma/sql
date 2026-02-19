-- b. Create indexes and optimize the query to improve performance. After creating the indexes, compare the query execution time before and after applying the indexes.

-- Before running below step to create indexes and run execution plan,
-- go the query_performace.sql file and run the all step inside that file

	USE AdventureWorks2025;
    GO

	-- 1. Create Index on SalesOrderDetail for aggregation & join
		-- Converts the table scan into an Index Seek. Aggregation (SUM(LineTotal)) can now use the index.
		-- Recreate IX_SalesOrderDetail_SalesOrderID to include LineTotal
		-- DROP INDEX IX_SalesOrderDetail_SalesOrderID ON Sales.SalesOrderDetail;
		
		-- Rename index IX_SalesOrderDetail_SalesOrderID to IX_SalesOrderDetail_SalesOrderID_OLD for future usage
		-- EXEC sp_rename 'Sales.SalesOrderDetail.IX_SalesOrderDetail_SalesOrderID',   'IX_SalesOrderDetail_SalesOrderID_OLD', 'INDEX';

		CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_SalesOrderID 
		ON Sales.SalesOrderDetail (SalesOrderID)
		INCLUDE (LineTotal);

	
	-- 2. Create Index on SalesOrderHeader to resolve the sorting by OrderDate and full index on SalesOrderHeader
		-- Drop & recreate IX_SalesOrderHeader_SalesOrderID_CustomerID as a covering index
		-- DROP INDEX IX_SalesOrderHeader_SalesOrderID_CustomerID ON Sales.SalesOrderHeader;

        -- Rename index IX_SalesOrderHeader_SalesOrderID_CustomerID to IX_SalesOrderHeader_CustomerID_OLD for future usage
		-- EXEC sp_rename 'Sales.SalesOrderHeader.IX_SalesOrderHeader_SalesOrderID_CustomerID', 'IX_SalesOrderHeader_SalesOrderID_CustomerID_OLD', 'INDEX';
	
		CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_SalesOrderID_CustomerID
		ON Sales.SalesOrderHeader (SalesOrderID, CustomerID)
		INCLUDE (OrderDate);

    -- 3. Create Index on Customer for customer lookup to avoid clustered scan
		-- Drop & recreate IX_Customer_CustomerID as a covering index
		-- DROP INDEX IX_Customer_CustomerID ON Sales.Customer;

		-- Rename index IX_Customer_CustomerID to IX_Customer_CustomerID_OLD for future usage
		-- EXEC sp_rename 'Sales.Customer.IX_Customer_CustomerID',  'IX_Customer_CustomerID_OLD', 'INDEX';
	
		CREATE NONCLUSTERED INDEX IX_Customer_CustomerID
		ON Sales.Customer (CustomerID)
		INCLUDE (AccountNumber);

-- Generate and review the execution plan after Indexing
	SET STATISTICS IO ON;
	SET STATISTICS TIME ON;
	
	SELECT 
		c.CustomerID, c.PersonID, c.StoreID, c.AccountNumber AS CustomerAccount,
		soh.SalesOrderID, soh.OrderDate, SUM(sod.LineTotal) AS TotalAmount
	FROM Sales.Customer c
	JOIN Sales.SalesOrderHeader soh ON c.CustomerID = soh.CustomerID
	JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
	GROUP BY c.CustomerID, c.PersonID, c.StoreID, c.AccountNumber, soh.SalesOrderID, soh.OrderDate
	ORDER BY soh.OrderDate;
	
	SET STATISTICS IO OFF;
	SET STATISTICS TIME OFF;