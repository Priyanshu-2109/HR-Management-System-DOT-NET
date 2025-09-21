-- Fix HR Management Database Schema to match Entity Framework Models
-- This script corrects the column names and structure to match the EDMX definitions

USE HRManagementDB;

-- Drop existing tables that have incorrect structure (in dependency order)
DROP TABLE IF EXISTS Transfer_Info;
DROP TABLE IF EXISTS SalaryHistory;
DROP TABLE IF EXISTS Promotion;
DROP TABLE IF EXISTS SalaryHead;
DROP TABLE IF EXISTS Attendence;

-- Recreate SalaryHead table with correct structure
CREATE TABLE [SalaryHead] (
    [ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Head_Name] varchar(50) NULL,
    [Rate] float NULL,
    [Activity] bit NULL
);

-- Recreate Promotion table with correct structure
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

-- Recreate SalaryHistory table with correct structure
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

-- Recreate Attendence table (keeping existing structure as it seems correct)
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

-- Recreate Transfer_Info table (keeping existing structure)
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

-- Insert some sample data for testing
INSERT INTO [SalaryHead] ([Head_Name], [Rate], [Activity]) VALUES 
('Basic Salary', 1.0, 1),
('House Rent Allowance', 0.5, 1),
('Medical Allowance', 0.15, 1),
('Conveyance Allowance', 0.1, 1);

INSERT INTO [Promotion] ([EmpID], [Promotion_type], [Amount], [Active_date], [promotion_active], [Basics], [House_Rent], [Medical], [Convences], [Taxes], [Gross_Salary]) VALUES 
(NULL, 'Annual Increment', 5000.00, GETDATE(), GETDATE(), 45000.00, 22500.00, 6750.00, 4500.00, 2250.00, 81000.00);

PRINT 'Database schema corrected successfully to match Entity Framework models!'