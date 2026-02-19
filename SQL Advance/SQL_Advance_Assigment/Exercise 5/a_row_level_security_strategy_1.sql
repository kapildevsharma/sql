-- a. Design a row-level security strategy to restrict access to sensitive data in the Sales.SalesOrderHeader table based on user roles. Only allow users with specific roles to see sales data for their assigned regions.
  
	-- Create a schema for security objects and Region-to-Role Mapping Table
	USE AdventureWorks2025;
	-- Stpe 1. Create a schema for security objects if it doesn't exist
	IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Security')
		EXEC('CREATE SCHEMA Security');
	GO

	-- Step 2. Run the Mapping table command
	IF OBJECT_ID('Security.RoleRegionAccess', 'U') IS NULL
	BEGIN
		CREATE TABLE Security.RoleRegionAccess
		(
			RoleName SYSNAME NOT NULL,
			TerritoryID INT NOT NULL,
			CONSTRAINT PK_RoleRegionAccess PRIMARY KEY (RoleName, TerritoryID)
		);
	END
	GO

	-- Step 3. Run the Roles representing sales regions
	CREATE ROLE Sales_US_East;
	CREATE ROLE Sales_Europe;
	CREATE ROLE Sales_Pacific;
	GO

	-- Step 4. Assign Territories to Roles
	INSERT INTO Security.RoleRegionAccess (RoleName, TerritoryID)
	VALUES
	-- US territories
	('Sales_US_East', 1),
	('Sales_US_East', 2),
	('Sales_US_East', 3),
	('Sales_US_East', 4),
	('Sales_US_East', 5),
	-- Europe territories
	('Sales_Europe', 7),
	('Sales_Europe', 8),
	('Sales_Europe', 10),
	-- Pacific territories
	('Sales_Pacific', 9);
	GO

-- then run row_level_security_strategy_2.sql file  for next step