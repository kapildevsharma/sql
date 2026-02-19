-- a. Design a row-level security strategy to restrict access to sensitive data in the Sales.SalesOrderHeader table based on user roles. Only allow users with specific roles to see sales data for their assigned regions.
   -- Before running it, run all steps of row_level_security_strategy_1.sql file
   -- Start here
	USE AdventureWorks2025;
	GO
	-- Step 1. Create the Row-Level Security Function

	-- Drop existing function if it exists
	IF OBJECT_ID('Security.fn_SalesOrderHeader_RLS', 'TF') IS NOT NULL
		DROP FUNCTION Security.fn_SalesOrderHeader_RLS;
	GO

	CREATE FUNCTION Security.fn_SalesOrderHeader_RLS
	(
		@TerritoryID INT
	)
	RETURNS TABLE
	WITH SCHEMABINDING
	AS
	RETURN
	(
		SELECT 1 AS AccessGranted
		WHERE 
		(
			IS_ROLEMEMBER('db_owner') = 1
			OR USER_NAME() IN ('sa','SuperUser')
			OR EXISTS
			(
				SELECT 1
				FROM Security.RoleRegionAccess rra
				WHERE rra.TerritoryID = @TerritoryID
				  AND IS_ROLEMEMBER(rra.RoleName) = 1
			)
		)
	);
	GO

	-- Step 3. Apply the Security Policy
	CREATE SECURITY POLICY Security.SalesOrderHeaderPolicy
	ADD FILTER PREDICATE Security.fn_SalesOrderHeader_RLS(TerritoryID)
	ON Sales.SalesOrderHeader
	WITH (STATE = ON);
	GO

