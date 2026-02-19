-- b. Write a function that retrieves the details of a specific sales order, including the SalesOrderID, OrderDate, and TotalAmount from the Sales.SalesOrderHeader table, as well as the ProductID, OrderQty, and UnitPrice from the Sales.SalesOrderDetail table. The function should return a table containing these details for the given SalesOrderID.

USE AdventureWorks2025;
GO

CREATE OR ALTER FUNCTION dbo.fn_GetSalesOrderDetails
	(
		@SalesOrderID INT
	)
	RETURNS TABLE
	AS
	RETURN
	(
		SELECT 
			h.SalesOrderID,
			h.OrderDate,
			h.TotalDue AS TotalAmount,
			d.ProductID,
			d.OrderQty,
			d.UnitPrice
		FROM Sales.SalesOrderHeader h
		INNER JOIN Sales.SalesOrderDetail d
			ON h.SalesOrderID = d.SalesOrderID
		WHERE h.SalesOrderID = @SalesOrderID
	);
	GO

	-- Test the funcation 
	SELECT * FROM dbo.fn_GetSalesOrderDetails(43663);
	
	