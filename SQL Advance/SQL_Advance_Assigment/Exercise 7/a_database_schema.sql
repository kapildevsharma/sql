-- a. Create a database schema for analyzing sales and marketing data, including entities for products, sales orders, customers, and marketing campaigns. Ensure the schema adheres to normalization principles to avoid redundancy and maintain data integrity.
 	-- Use master database then drop database SalesMarketingDB
	-- USE master;
	-- DROP DATABASE SalesMarketingDB;

	CREATE DATABASE SalesMarketingDB;
	GO

	USE SalesMarketingDB;
	GO

	SET ANSI_NULLS ON
	GO

	SET QUOTED_IDENTIFIER ON
	GO

	-- Product Table
	CREATE TABLE dbo.Product (
		ProductID        INT IDENTITY(1,1) CONSTRAINT PK_Product PRIMARY KEY,
		ProductName      NVARCHAR(200) NOT NULL,
		ProductCategory  NVARCHAR(100) NOT NULL,
		UnitPrice        DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
		IsActive         BIT NOT NULL DEFAULT 1,
		CreatedDate      DATETIME2(3) NOT NULL DEFAULT SYSDATETIME()
	);
	GO

	-- Customer Table
	CREATE TABLE dbo.Customer (
		CustomerID     INT IDENTITY(1,1) CONSTRAINT PK_Customer PRIMARY KEY,
		FirstName      NVARCHAR(100) NOT NULL,
		LastName       NVARCHAR(100) NOT NULL,
		Email          NVARCHAR(255) UNIQUE,
		Phone          NVARCHAR(50),
		City           NVARCHAR(100),
		Country        NVARCHAR(100),
		CreatedDate    DATETIME2(3) NOT NULL DEFAULT SYSDATETIME()
	);
	GO

	-- MarketingCampaign Table
	CREATE TABLE dbo.MarketingCampaign (
		CampaignID     INT IDENTITY(1,1) CONSTRAINT PK_Campaign PRIMARY KEY,
		CampaignName   NVARCHAR(200) NOT NULL,
		StartDate      DATE NOT NULL,
		EndDate        DATE,
		BudgetAmount   DECIMAL(12,2),
		Description    NVARCHAR(255),
		CreatedDate    DATETIME2(3) NOT NULL DEFAULT SYSDATETIME()
	);
	GO

	-- SalesOrderHeader Table
	CREATE TABLE dbo.SalesOrderHeader (
		SalesOrderID   INT IDENTITY(1,1) CONSTRAINT PK_SalesOrder PRIMARY KEY,
		OrderDate      DATETIME2(3) NOT NULL,
		CustomerID     INT NOT NULL,
		CampaignID     INT NULL,
		OrderStatus    NVARCHAR(20) NOT NULL DEFAULT 'Pending',
		CreatedDate    DATETIME2(3) NOT NULL DEFAULT SYSDATETIME(),

		CONSTRAINT FK_Order_Customer
			FOREIGN KEY (CustomerID) REFERENCES dbo.Customer(CustomerID),

		CONSTRAINT FK_Order_Campaign
			FOREIGN KEY (CampaignID) REFERENCES dbo.MarketingCampaign(CampaignID)
	);
	Go

	-- SalesOrderDetail Table
	CREATE TABLE dbo.SalesOrderDetail (
		SalesOrderDetailID INT IDENTITY(1,1) CONSTRAINT PK_OrderDetail PRIMARY KEY,
		SalesOrderID       INT NOT NULL,
		ProductID          INT NOT NULL,
		Quantity           INT NOT NULL CHECK (Quantity > 0),
		UnitPrice          DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),

		CONSTRAINT FK_OrderDetail_Order
			FOREIGN KEY (SalesOrderID) REFERENCES dbo.SalesOrderHeader(SalesOrderID),

		CONSTRAINT FK_OrderDetail_Product
			FOREIGN KEY (ProductID) REFERENCES dbo.Product(ProductID),

		CONSTRAINT UQ_Order_Product UNIQUE (SalesOrderID, ProductID)
	);
	GO
