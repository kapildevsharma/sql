	USE AdventureWorks2025;
    GO

-- a. Analyze the performance of a query that retrieves all orders with their total amounts and the associated customer details. Use the Sales.SalesOrderHeader, Sales.SalesOrderDetail, and Sales.Customer tables. Generate and review the execution plan to identify performance bottlenecks.
	SELECT 
		c.CustomerID, c.PersonID, c.StoreID, c.AccountNumber AS CustomerAccount,
		soh.SalesOrderID, soh.OrderDate, SUM(sod.LineTotal) AS TotalAmount
	FROM Sales.Customer c
	JOIN Sales.SalesOrderHeader soh ON c.CustomerID = soh.CustomerID
	JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
	GROUP BY c.CustomerID, c.PersonID, c.StoreID, c.AccountNumber, soh.SalesOrderID, soh.OrderDate
	ORDER BY soh.OrderDate;

	-- Generate and review the execution plan to identify performance bottlenecks Before Indexing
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
	GO
	
-- After running above execution plan and get the message of query
-- then go the optimize_query_performace.sql file and run the all step inside that file
