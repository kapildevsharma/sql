-- b. Create a database user and assign permissions to ensure least privilege access.

	USE AdventureWorks2025;
	GO

	-- Create a SQL Server login
	CREATE LOGIN SalesUser_US WITH PASSWORD = 'StrongPassword!123';
	CREATE LOGIN SalesUser_Europe WITH PASSWORD = 'StrongPassword!123';
	GO

	-- Create corresponding database user
	CREATE USER SalesUser_US FOR LOGIN SalesUser_US;
	CREATE USER SalesUser_Europe FOR LOGIN SalesUser_Europe;
	GO
	
	-- Assign user to a role
	ALTER ROLE Sales_US_East ADD MEMBER SalesUser_US;
	ALTER ROLE Sales_Europe ADD MEMBER SalesUser_Europe;
	GO

	-- Grant only SELECT on Sales.SalesOrderHeader
	GRANT SELECT ON Sales.SalesOrderHeader TO SalesUser_US;
	GRANT SELECT ON Sales.SalesOrderHeader TO SalesUser_Europe;
	GO

	-- Impersonate a user
	EXECUTE AS USER = 'SalesUser_Europe';  
	SELECT distinct TerritoryID FROM Sales.SalesOrderHeader;
	REVERT;
	GO
	
	-- Test US East user
	EXECUTE AS USER = 'SalesUser_US';
	SELECT distinct TerritoryID FROM Sales.SalesOrderHeader;
	REVERT;
