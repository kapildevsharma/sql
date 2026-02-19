use AdventureWorks2025;

-- Exercise 1:Using the AdventureWorks database, perform the following queries.

-- a. Display the number of records in the [SalesPerson] table. (Schema(s) involved: Sales)
SELECT COUNT(*) as TotalSalesPerson from Sales.SalesPerson;

-- b. SeSTATISTICS TIME ONlect both the FirstName and LastName of records from the Person table where the FirstName begins with the letter �B�. (Schema(s) involved: Person)
Select FirstName, LastName from Person.Person where FirstName like 'B%'; 

-- c. Select a list of FirstName and LastName for employees where Title is one of Design Engineer, Tool Designer or Marketing Assistant. (Schema(s) involved: HumanResources, Person)
Select p.FirstName, p.LastName from HumanResources.Employee emp 
inner join Person.Person p on p.BusinessEntityID = emp.BusinessEntityID 
where emp.JobTitle in ('Design Engineer', 'Tool Designer', 'Marketing Assistant'); 

-- d. Display the Name and Color of the Product with the maximum weight. (Schema(s) involved: Production)
select p.Name, p.Color, p.weight from Production.Product p where weight = (select MAX(Weight) from Production.Product);
-- or
select TOP 1 name, Color, weight from Production.Product order by weight desc;

-- e. Display Description and MaxQty fields from the SpecialOffer table. Some of the MaxQty values are NULL, in this case display the value 0.00 instead. (Schema(s) involved: Sales)
select Description, COALESCE(MaxQty,0.00) as MaxQty from Sales.SpecialOffer;

-- f. Display the overall Average of the [CurrencyRate].[AverageRate] values for the exchange rate �USD� to �GBP� for the year 2005 i.e. FromCurrencyCode = �USD� and ToCurrencyCode = �GBP�. Note: The field [CurrencyRate].[AverageRate] is defined as 'Average exchange rate for the day.' (Schema(s) involved: Sales)
select avg(cr.AverageRate) as overallAverage from Sales.CurrencyRate cr where cr.FromCurrencyCode = 'USD' and cr.ToCurrencyCode = 'GBP' and year(cr.ModifiedDate) = 2005

-- g. Display the FirstName and LastName of records from the Person table where FirstName contains the letters �ss�.Display an additional column with sequential numbers for each row returned beginning at integer 1. (Schema(s) involved: Person)
Select ROW_NUMBER() over (ORDER BY BusinessEntityID) as SeqNo, p.FirstName, p.LastName from Person.Person p 
where p.FirstName like '%ss%';

-- Sales people receive various commission rates that belong to 1 of 4 bands. 
-- (Schema(s) involved: Sales) 
-- Commission % Commission Band 
-- 0.00			Band 0
-- Up To 1%		Band 1 
-- Up To 1.5%	Band 2
-- Greater 1.5% Band 3

-- h. Display the [SalesPersonID] with an additional column entitled �Commission Band� indicating the appropriate band as above.

select s.BusinessEntityID as SalesPersonID, 
CASE 
	when s.CommissionPct=0.00 then 'Band 0'
	when s.CommissionPct > 0.00  and s.CommissionPct <= 0.01 then 'Band 1'
	when s.CommissionPct > 0.01  and s.CommissionPct <= 0.015 then 'Band 2'
	when s.CommissionPct > 0.015 then 'Band 3'
END as 'Commission Band' 
From Sales.SalesPerson s ;


-- i. Display the managerial hierarchy from Ruth Ellerbrock (person type � EM) up to CEO Ken Sanchez. Hint: use [uspGetEmployeeManagers] (Schema(s) involved: [Person], [HumanResources])

DECLARE @EmplyeeId INT;
select @EmplyeeId = BusinessEntityID from Person.person where FirstName = 'Ruth' and LastName ='Ellerbrock' and PersonType = 'EM';
EXEC dbo.uspGetEmployeeManagers @BusinessEntityID = @EmplyeeId;

-- j. Display the ProductId of the product with the largest stock level. Hint: Use the Scalar-valued function [dbo]. [UfnGetStock]. (Schema(s) involved: Production)
select TOP 1 productId, dbo.UfnGetStock(ProductID) from Production.Product ORDER BY dbo.UfnGetStock(ProductID) DESC;

-- Exercise 2: Write separate queries using a join, a subquery, a CTE, and then an EXISTS to list all AdventureWorks customers who have not placed an order.
-- join
SELECT c.CustomerID FROM Sales.Customer c LEFT JOIN Sales.SalesOrderHeader soh ON c.CustomerID = soh.CustomerID 
 WHERE soh.CustomerID IS NULL;

--- subquery
SELECT CustomerID FROM Sales.Customer where CustomerID not in (select CustomerID from Sales.SalesOrderHeader);

-- CTE
WITH CustomersWithOrders AS (SELECT DISTINCT CustomerID FROM Sales.SalesOrderHeader )

SELECT c.CustomerID FROM Sales.Customer c LEFT JOIN CustomersWithOrders cwo ON c.CustomerID = cwo.CustomerID
WHERE cwo.CustomerID IS NULL;

-- EXISTS
SELECT c.CustomerID FROM Sales.Customer c where not exists 
( select 1 from Sales.SalesOrderHeader soh where c.CustomerID = soh.CustomerID );


-- Exercise 3: Show the most recent five orders that were purchased from account numbers that have spent
-- more than $70,000 with AdventureWorks.

SELECT TOP 5 * FROM Sales.SalesOrderHeader
WHERE AccountNumber IN ( 
	SELECT AccountNumber FROM Sales.SalesOrderHeader GROUP BY AccountNumber HAVING SUM(TotalDue) > 70000
) order by OrderDate desc;



-- Exercise 4: Create a function that takes as inputs a SalesOrderID, a Currency Code, and a date, 
-- and returns a table of all the SalesOrderDetail rows for that Sales Order including Quantity, ProductID, UnitPrice, 
-- and the unit price converted to the target currency based on the end of day rate for the date provided. 
-- Exchange rates can be found in the Sales.CurrencyRate table.

USE [AdventureWorks2025]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION dbo.ufnGetSalesOrderDetailsByCurrency (
@SalesOrderID int, 
@TargetCurrencyCode  nvarchar(3), 
@RateDate Date)
RETURNS @resultSalesOrderDetails TABLE
(
    SalesOrderID INT NOT NULL,
    OrderQty INT NOT NULL,
    ProductID INT NOT NULL,
    UnitPrice MONEY NOT NULL,
    UnitPriceInTargetCurrency MONEY NULL,
    ExchangeRateUsed MONEY NULL
)
AS 
BEGIN 
	INSERT INTO @resultSalesOrderDetails
    Select sod.SalesOrderID, sod.OrderQty, sod.ProductID, sod.UnitPrice, 
    sod.UnitPrice * cr.EndOfDayRate AS UnitPriceInTargetCurrency, cr.EndOfDayRate AS ExchangeRateUsed
	from Sales.SalesOrderDetail sod LEFT JOIN Sales.CurrencyRate cr
    on cr.ToCurrencyCode = @TargetCurrencyCode  AND CR.CurrencyRateDate = @RateDate
	where sod.SalesOrderID = @SalesOrderID;

    RETURN;

END;
GO

-- @TargetCurrencyCode = ARS, MXN
SELECT * FROM dbo.ufnGetSalesOrderDetailsByCurrency(43679, 'ARS', '2022-05-30');

-- Exercise 5: Write a Procedure supplying name information from the Person.Person table and accepting a filter for the 
--first name. 

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

IF OBJECT_ID('dbo.uspGetPersonByFirstName') IS NOT NULL
  DROP PROCEDURE uspGetPersonByFirstName
GO

CREATE PROCEDURE dbo.uspGetPersonByFirstName
	-- Add the parameters for the stored procedure here
	@FirstNameFilter NVARCHAR(50) = NULL
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from interfering with SELECT statements.
	SET NOCOUNT ON;

	SELECT FirstName, MiddleName, LastName from Person.Person where FirstName Like '%' + @FirstNameFilter + '%'
	order by FirstName, LastName

END
GO
 
-- Test normal case
-- EXEC dbo.uspGetPersonByFirstName 'Alex';

-- Write a Procedure supplying name information from the Person.Person table and accepting a filter for the first name. 
-- Alter the above Store Procedure to supply Default Values if user does not enter any value.

 ALTER PROCEDURE dbo.uspGetPersonByFirstName
	-- Add the parameters for the stored procedure here
	@FirstNameFilter NVARCHAR(50) = 'Ken'
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT FirstName, MiddleName, LastName from Person.Person where FirstName Like '%' + @FirstNameFilter + '%'
	order by FirstName, LastName

END
GO


EXEC dbo.uspGetPersonByFirstName 'Joy';
EXEC dbo.uspGetPersonByFirstName ;


-- Exercise 6: Write a trigger for the Product table to ensure the list price can never be raised more than 15 Percent 
-- in a single change. Modify the above trigger to execute its check code only if the ListPrice column is updated

USE [AdventureWorks2025];
GO

-- Drop existing trigger if it exists
IF OBJECT_ID('Production.UpdatePriceLimitTrigger', 'TR') IS NOT NULL
    DROP TRIGGER Production.UpdatePriceLimitTrigger;
GO

-- Create the trigger
CREATE TRIGGER Production.UpdatePriceLimitTrigger
ON Production.Product
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Run logic only if ListPrice was updated
    IF UPDATE(ListPrice)
    BEGIN
        -- Check for any product where the new ListPrice is more than 15% above the old ListPrice
        IF EXISTS (
            SELECT 1
            FROM inserted i
            INNER JOIN deleted d
                ON i.ProductID = d.ProductID
            WHERE i.ListPrice > d.ListPrice * 1.15
        )
        BEGIN
            -- Throw error and abort transaction
            RAISERROR('LIST PRICE ENTERED IS MORE THAN 15 PERCENT OF CURRENT PRICE. TRANSACTION TERMINATED.', 16, 1);
            ROLLBACK TRANSACTION;
            RETURN;
        END
    END
END;

