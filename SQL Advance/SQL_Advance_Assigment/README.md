Instructions for executing and testing the code for every exercises

Exercise 1.
	a. Create a new store procedure that uses cursors and dynamic SQL to increase the StandardCost of products in the Production.Product table by a specified percentage. The procedure should only apply the increase to products with a StandardCost below a certain threshold.
	Open the file 'a_stored procedure_dynamic_sql.sql' and perform below steps.	
		Step 1. USE database 'AdventureWorks2025'
		Step 2. Create new procedure 'IncreaseProductStandardCost' with cursors and dynamic SQL.
		Step 3. Exceute the Store procedure to update value of column 'StandardCost' of table 'Product'
		Step 4. Verify the udpation in table 'Product' by seleting record with specified product id.
	
	b. Write a function that retrieves the details of a specific sales order, including the SalesOrderID, OrderDate, and TotalAmount from the Sales.SalesOrderHeader table, as well as the ProductID, OrderQty, and UnitPrice from the Sales.SalesOrderDetail table. The function should return a table containing these details for the given SalesOrderID.
	Open the file 'b_GetSpecifiedSalesOrderDetailsFunction.sql' and perform below steps	
		Step 1. USE database 'AdventureWorks2025'
		Step 2. Create new fucntion 'IncreaseProductStandardCost' to retrieve the details for SalesOrderID
		Step 3. Call the fucntion to get requried detail for SalesOrderID '43663'


Exercise 2.
	a. Analyze the performance of a query that retrieves all orders with their total amounts and the associated customer details. Use the Sales.SalesOrderHeader, Sales.SalesOrderDetail, and Sales.Customer tables. Generate and review the execution plan to identify performance bottlenecks.
	Open the file 'a_query_performance.sql' and perform below steps	
		Step 1. USE database 'AdventureWorks2025'
		Step 2. Create new query that retrieves all orders with their total amounts and the associated customer details
		Step 3. Generate the execution plan with following commands and run above query.
			a. SET STATISTICS IO ON-> Show I/O (disk + memory) usage statistics for each table accessed
			b. SET STATISTICS TIME ON -> Shows CPU time and elapsed time for query execution.
		Step 4. Capture the execution plan to capture the execution plan 'plan_before_indexing.sqlplan' and image 'plan_before_indexing.png' file

	b. Create indexes and optimize the query to improve performance. After creating the indexes, compare the query execution time before and after applying the indexes.
	Open the file b_optimize_query_performace.sql' and perform below steps	
		Step 1. USE database 'AdventureWorks2025'
		Step 2. For improving performance, Create NONCLUSTERED indrex for tables 'SalesOrderDetail', ',SalesOrderHeader' and 'Customer'
		Step 3. Apply the indexing, generate the execution plan with following commands and run above query.
			a. SET STATISTICS IO ON-> Show I/O (disk + memory) usage statistics for each table accessed
			b. SET STATISTICS TIME ON -> Shows CPU time and elapsed time for query execution.
		Step 4. Capture the execution plan to capture the execution plan in file 'plan_after_indexing.sqlplan' and image 'plan_after_indexing.png' file
		Step 5. Compare the query execution time before and after applying the indexes and save information in this file 'b_compareQueryexecutionTimeBothCase.txt'.


Exercise 3.
	a. Design an SSIS package that extracts sales order data older than 1 year from the Sales.SalesOrderHeader table and archives it into a new table Archive.SalesOrderHistory. The package should handle the extraction, transformation (if needed), and loading (ETL) process.	
	Open the file 'a_archives_sales_order_package.sql' and perform below steps
		Step 1. USE database 'AdventureWorks2025'
		Step 2. Create new schema 'Archive'
		Step 3. Create new archive table 'Archive.SalesOrderHistory' same as table 'Sales.SalesOrderHeader' and along with 'archiveDate' column

		Step 4. Open the Visual Studio and create Create New Project "SalesOrderArchivalFor1Year"  with selected "Integration Services Project".

		Step 6. After creating project with complete configuration then run the project with execute package. After successfully execute package , clean archive table 'table 'Archive.SalesOrderHistory'.
		Step 6. Deploy package to archive into archive table 'table 'Archive.SalesOrderHistory'' and delete archived rows from original table 'Sales.SalesOrderHeader'
			
	b. Design an SSIS package that performs real-time data integration by capturing changes in the Sales.SalesOrderHeader table using Change Data Capture (CDC) and loading the changes into a Staging.SalesOrderChanges table.
		
		Open the file 'b2_CreateStagingTable.sql' and perform below steps
			Step 1. USE database 'AdventureWorks2025'
			Step 2. Create new schema 'Staging'
			Step 3. Create new CDC Staging Table 'Staging.SalesOrderChanges'


Exercise 5.
	a. Design a row-level security strategy to restrict access to sensitive data in the Sales.SalesOrderHeader table based on user roles. Only allow users with specific roles to see sales data for their assigned regions.
		Open the file 'a_row_level_security_strategy_1.sql' and perform below steps
			Step 1. USE database 'AdventureWorks2025'
			Step 2. Create new schema 'Security'
			Step 3. Create new table 'RoleRegionAccess' to store the sales regions and territoryId of table 'Sales.SalesOrderHeader'	
			Step 4. Create new roles representing sales regions
			Step 5. Insert all sale regiones role and territoryId into table 'RoleRegionAccess'
		Open the file 'a_row_level_security_strategy_2.sql' and perform below steps
			Step 1. USE database 'AdventureWorks2025'
			Step 2. Create new schema 'Security'
			Step 3. Create new security fucntion to allow users with specific roles to see sales data for their assigned regions.
			Step 4. Apply the Security Policy on table 'Sales.SalesOrderHeader'
	
	b. Create database users and assign permissions to ensure least privilege access. Open the file 'b_user_permissions.sql' and perform below steps
		Step 1. USE database 'AdventureWorks2025'
		Step 2. Create new SQL Server login and corresponding database user
		Step 3. Create new table 'RoleRegionAccess' to store the sales regions and territoryId of table 'Sales.SalesOrderHeader'	
		Stpe 4. Assign newly users to specified role
		Stpe 5. Grant only SELECT on Sales.SalesOrderHeader to specified users
		Stpe 6. Impersonate a user and run query


Exercise 6.
	a. Create a backup and recovery plan for the Adventure Works database. Open the file 'a_backUp_recovery.sql' and perform below steps	
		Step 1. USE database 'AdventureWorks2025'
		Step 2. Backup the database 'AdventureWorks2025' and save it in location 'C:\Kapil\SQL Training\SQL Advance\SQL_Advance_Assigment\Database_BackUp\' with file name 'AdventureWorks2025_Kapil_Full.bak'. 
			a. WITH FORMAT, INIT -> Creates backup to start fresh and overwrite everything. 
		Step 3. Restore the database backup by using backUp location 'C:\Kapil\SQL Training\SQL Advance\SQL_Advance_Assigment\Database_BackUp\AdventureWorks2025_Kapil_Full.bak'
			a. WITH RECOVERY -> Finalizes the restore process. Rolls back any uncommitted transactions. Brings the database online and usable.
	
	b. Use SQL Server Management Studio to restore the database from a backup.
		Step 1. Open the b_STEP_RESTORE_DB_BACKUP_WITH_SQL_Server_Mgmt_Studio.txt file
		Step 2. Follow all mentioned steps. For more details, refer the given url (https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure?view=sql-server-ver16&tabs=ssms ) to restore the db 


Exercise 7.
	a. Create a database schema for analyzing sales and marketing data. Open the file 'a_database_schema.sql' and perform below steps	
		Step 1. Create new database SalesMarketingDB schema
		Step 2. Create new table for Product, Customer , MarketingCampaign, SalesOrderHeader, SalesOrderDetail into database SalesMarketingDB to ensure the normalization principles.
	
	b. For denormalizing to improve performance for reporting or frequent queries
		Open the b_1_denormalized.sql file
			Step 1. USE database 'SalesMarketingDB'
			Step 2. Add new columns 'TotalOrderAmount' and 'TotalQuantity' into table 'SalesOrderHeaderAlter'
		Open the b_2_performance_reporting_frequent_queries.sql
			Step 1. USE database 'SalesMarketingDB' and 
			Step 2. Create new trigger 'trg_UpdateOrderSummary' for 'insert', 'udpate' and 'delete' event on table 'SalesOrderDetail' to insert new value in newly added summary columns of this table
			Step 3. Create non clusterd index on table 'SalesOrderHeader' , 'SalesOrderDetail'
			Step 4. To verify the trigger event so insert few record in table 'SalesOrderDetails' and verify record in this table 'SalesOrderDetails'


