-- b. Design an SSIS package that performs real-time data integration by capturing changes in the Sales.SalesOrderHeader table using Change Data Capture (CDC) and loading the changes into a Staging.SalesOrderChanges table.

	USE AdventureWorks2025;
	GO
	
-- Step 2. Enable CDC on Database and Table
	
	-- Enable CDC on the database
	EXEC sys.sp_cdc_enable_db;
	GO

	-- Verify Change Data Capture on database
	SELECT is_cdc_enabled FROM sys.databases WHERE name = 'AdventureWorks2025';
	
	-- Enable CDC on Sales.SalesOrderHeader table
	EXEC sys.sp_cdc_enable_table
		@source_schema = 'Sales',
		@source_name   = 'SalesOrderHeader',
		@role_name     = NULL,
		@supports_net_changes = 1;
	GO
	
	-- Verify Change Data Capture (CDC) on Sales.SalesOrderHeader table
	SELECT *  FROM cdc.change_tables;
	
	 -- then open b2_CreateStagingTable.sql and run the script for creating Staging Table for CDC 	