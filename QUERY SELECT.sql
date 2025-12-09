-- Query Select and TimeDimension

CREATE TABLE TimeDimension(
	TimeCode INT PRIMARY KEY IDENTITY(1,1),
	[Date] DATE,
	[Day] INT,
	[Month] INT,
	[Quarter] INT,
	[Year] INT
)

CREATE TABLE FilterTimeStamp(
	TableName VARCHAR(50) PRIMARY KEY,
	LastEtl DATETIME
	)
	

	-- kita mau bikin kondisi 
	-- kondisi pertama, kalau datanya udah ada, dan mau melakukan etl dari tanggal etl terakhir dilakukan
	-- kondisi kedua, kalau belum ada data 

	IF EXISTS(
		SELECT LastEtl FROM [VanMart_OLAP]..FilterTimeStamp
		WHERE TableName = 'TimeDimension'
		)
	BEGIN
	SELECT DISTINCT 
		X.Date,
		DAY (X.Date) as [Day],
		MONTH (X.Date) as [Month],
		DATEPART (QUARTER, X.Date) as [Quarter],
		YEAR ( X.Date) as [Year]

	FROM
	(SELECT SalesDate AS [Date] FROM [VanMart]..TrSalesHeader
	UNION
	SELECT PurchaseDate as [Date] FROM [VanMart]..TrPurchaseHeader
	UNION
	SELECT SubscriptionStartDate as [Date] FROM [VanMart]..TrSubscriptionHeader
	UNION
	SELECT ReturnDate as [Date] FROM [VanMart]..TrReturnHeader) AS X
	WHERE (SELECT LastEtl FROM [VanMart_OLAP]..FilterTimeStamp
		WHERE TableName = 'TimeDimension') < X.Date
	END
	ELSE
	BEGIN
	SELECT DISTINCT 
		X.Date,
		DAY (X.Date) as [Day],
		MONTH (X.Date) as [Month],
		DATEPART (QUARTER, X.Date) AS [Quarter],
		YEAR ( X.Date) as [Year]

	FROM
	(SELECT SalesDate AS [Date] FROM [VanMart]..TrSalesHeader
	UNION
	SELECT PurchaseDate as [Date] FROM [VanMart]..TrPurchaseHeader
	UNION
	SELECT SubscriptionStartDate as [Date] FROM [VanMart]..TrSubscriptionHeader
	UNION
	SELECT ReturnDate as [Date] FROM [VanMart]..TrReturnHeader) AS X

	END

	-- Query kalau misalny dia ada data lu mw dia update, kalo gada data lu mau dia insert

	IF EXISTS(
		SELECT LastEtl FROM [VanMart_OLAP]..FilterTimeStamp
		WHERE TableName = 'TimeDimension'
		)
BEGIN
	UPDATE [VanMart_OLAP]..FilterTimeStamp
	SET LastEtl = GETDATE()
	WHERE TableName = 'TimeDimension'
END
ELSE
BEGIN
	INSERT INTO [VanMart_OLAP]..FilterTimeStamp
	VALUES ('TimeDimension', GETDATE())
END

-- Select query buat di visual studio khusus dimension table

SELECT CustomerID, CustomerName, CustomerGender, CustomerDOB, CustomerPhone, CustomerAddress FROM [VanMart]..MsCustomer
SELECT StaffID, StaffName, StaffDOB, StaffGender, StaffSalary FROM [VanMart]..MsStaff
SELECT GoodsID, GoodsName, GoodsSellingPrice, GoodsBuyingPrice  FROM [VanMart]..MsGoods
SELECT SupplierID, SupplierName, SupplierAddress FROM [VanMart]..MsSupplier
SELECT BranchID, BranchAddress FROM [VanMart]..MsBranch
SELECT BenefitID, BenefitName, BenefitPrice FROM [VanMart]..MsBenefit