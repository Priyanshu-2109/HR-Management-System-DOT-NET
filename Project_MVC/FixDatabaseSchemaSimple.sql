-- Fix HR Management Database Schema - Simple Version
-- This script drops and recreates only the problematic tables

USE HRManagementDB;

-- Drop existing tables that have incorrect structure (in dependency order)
IF OBJECT_ID('Transfer_Info', 'U') IS NOT NULL DROP TABLE Transfer_Info;
IF OBJECT_ID('SalaryHistory', 'U') IS NOT NULL DROP TABLE SalaryHistory;
IF OBJECT_ID('Promotion', 'U') IS NOT NULL DROP TABLE Promotion;
IF OBJECT_ID('SalaryHead', 'U') IS NOT NULL DROP TABLE SalaryHead;
IF OBJECT_ID('Attendence', 'U') IS NOT NULL DROP TABLE Attendence;

-- Recreate SalaryHead table with correct structure per EDMX
CREATE TABLE [SalaryHead] (
    [ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Head_Name] varchar(50) NULL,
    [Rate] float NULL,
    [Activity] bit NULL
);

-- Recreate Promotion table with correct structure per EDMX
CREATE TABLE [Promotion] (
    [PromotionID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [EmpID] int NULL,
    [Promotion_type] varchar(100) NULL,
    [Amount] money NULL,
    [Active_date] datetime NULL,
    [promotion_active] datetime NULL,
    [Basics] money NULL,
    [House_Rent] money NULL,
    [Medical] money NULL,
    [Convences] money NULL,
    [Taxes] money NULL,
    [Gross_Salary] money NULL,
    CONSTRAINT [FK_Promotion_Employee] FOREIGN KEY ([EmpID]) REFERENCES [Employee]([EmpID])
);

-- Recreate SalaryHistory table with correct structure per EDMX
CREATE TABLE [SalaryHistory] (
    [SalaryHistoryID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [EmpID] int NULL,
    [Dates] datetime NULL,
    [Basics] money NULL,
    [HouseRent] money NULL,
    [Medical] money NULL,
    [Convences] money NULL,
    [Taxes] money NULL,
    [Gross_Salary] money NULL,
    [PromotionID] int NULL,
    CONSTRAINT [FK_SalaryHistory_Employee] FOREIGN KEY ([EmpID]) REFERENCES [Employee]([EmpID]),
    CONSTRAINT [FK_SalaryHistory_Promotion] FOREIGN KEY ([PromotionID]) REFERENCES [Promotion]([PromotionID])
);

-- Recreate Attendence table (structure should be correct)
CREATE TABLE [Attendence] (
    [ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [InTime] varchar(20) NULL,
    [OutTime] varchar(20) NULL,
    [InTime_Lanch] varchar(20) NULL,
    [OutTime_Lanch] varchar(20) NULL,
    [Attend_Date] datetime NULL,
    [Statuss] varchar(20) NULL,
    [EmpID] int NULL,
    CONSTRAINT [FK_Attendence_Employee] FOREIGN KEY ([EmpID]) REFERENCES [Employee]([EmpID])
);

-- Recreate Transfer_Info table
CREATE TABLE [Transfer_Info] (
    [TransferID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [EmpID] int NULL,
    [OldDepartment] varchar(50) NULL,
    [NewDepartment] varchar(50) NULL,
    [OldDivision] varchar(50) NULL,
    [NewDivision] varchar(50) NULL,
    [OldSection] varchar(50) NULL,
    [NewSection] varchar(50) NULL,
    [TransferActiveDate] datetime NULL,
    [TransferDate] datetime NULL,
    [Remark] varchar(200) NULL,
    [StatusState] varchar(20) NULL,
    CONSTRAINT [FK_Transfer_Info_Employee] FOREIGN KEY ([EmpID]) REFERENCES [Employee]([EmpID])
);

PRINT 'Database schema fixed successfully!';