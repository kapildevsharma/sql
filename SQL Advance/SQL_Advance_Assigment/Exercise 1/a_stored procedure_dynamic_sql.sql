-- a. Create a stored procedure that uses cursors and dynamic SQL to increase the StandardCost of products in the Production.Product table by a specified percentage. The procedure should only apply the increase to products with a StandardCost below a certain threshold.

	USE AdventureWorks2025;
    GO

	CREATE OR ALTER PROCEDURE IncreaseProductStandardCost
		@IncreasePercent DECIMAL(5,2),
		@CostThreshold   MONEY
	AS
	BEGIN
		SET NOCOUNT ON;

		DECLARE @ProductID INT;
		DECLARE @SQL NVARCHAR(MAX);

		-- Cursor to select products below the threshold
		DECLARE product_cursor CURSOR FOR
		SELECT ProductID FROM Production.Product WHERE StandardCost < @CostThreshold;

		OPEN product_cursor;
		FETCH NEXT FROM product_cursor INTO @ProductID;

		WHILE @@FETCH_STATUS = 0
		BEGIN
			-- Dynamic SQL to update StandardCost for this product
			SET @SQL = N'
				UPDATE Production.Product 
				SET StandardCost = StandardCost + (StandardCost * @Percent / 100) 
				WHERE ProductID = @PID;
			';

			EXEC sp_executesql 
				@SQL,
				N'@Percent DECIMAL(5,2), @PID INT',
				@Percent = @IncreasePercent,
				@PID = @ProductID;

			FETCH NEXT FROM product_cursor INTO @ProductID;
		END;

		CLOSE product_cursor;
		DEALLOCATE product_cursor;
	END;
	GO

	-- Verify data in Product Table
	select * from  Production.Product where StandardCost< 100 and StandardCost<>0.0 ;  -- 98.77
	
    -- call the SP
	EXEC IncreaseProductStandardCost 
	@IncreasePercent = 50, 
    @CostThreshold = 100;
  
  	select * from  Production.Product where StandardCost< 100 and StandardCost<>0.0 ;  -- 606.4478

  -- Revert the update in Product Table
	UPDATE Production.Product SET StandardCost = 98.77 where ProductID = 514 ;
