-- VANMART

CREATE DATABASE VanMart_OLAP
GO
USE VanMart_OLAP

CREATE TABLE CustomerDimension(
	CustomerCode INT PRIMARY KEY IDENTITY(1,1),
	CustomerID CHAR(7),
	CustomerName VARCHAR(50),
	CustomerGender CHAR(1),
	CustomerDOB DATE,
	CustomerPhone VARCHAR(50),
	CustomerAddress VARCHAR(50)
	)

	CREATE TABLE StaffDimension(
	StaffCode INT PRIMARY KEY IDENTITY(1,1),
	StaffID CHAR(7),
	StaffName VARCHAR(50),
	StaffDOB DATE,
	StaffGender CHAR(1),
	StaffSalary INT,
	ValidFrom DATETIME, 
	ValidTo DATETIME
	)

	CREATE TABLE GoodsDimension(
	GoodsCode INT PRIMARY KEY IDENTITY(1,1),
	GoodsID CHAR(7),
	GoodsName VARCHAR(50),
	GoodsSellingPrice INT,
	GoodsBuyingPrice INT,
	ValidFrom DATETIME,
	ValidTo DATETIME
	)

CREATE TABLE SupplierDimension(
	SupplierCode INT PRIMARY KEY IDENTITY(1,1),
	SupplierID CHAR(7),
	SupplierName VARCHAR(50),
	SupplierAddress VARCHAR(50)
	)

	CREATE TABLE BranchDimension(
	BranchCode INT PRIMARY KEY IDENTITY(1,1),
	BranchID CHAR(7),
	BranchAddress VARCHAR(50),
	)

	CREATE TABLE BenefitDimension(
	BenefitCode INT PRIMARY KEY IDENTITY(1,1),
	BenefitID CHAR(7),
	BenefitName VARCHAR(50),
	BenefitPrice INT,
	ValidFrom DATETIME, 
	ValidTo DATETIME
	)

