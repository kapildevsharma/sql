-- b. Consider denormalizing parts of the schema to improve performance for reporting or frequent queries. For instance, add summary columns to the SalesOrderHeader table to speed up common aggregate queries.

	USE SalesMarketingDB
	GO

	ALTER TABLE dbo.SalesOrderHeader
	ADD
		TotalOrderAmount DECIMAL(14,2) NOT NULL DEFAULT 0,
		TotalQuantity    INT NOT NULL DEFAULT 0;
	