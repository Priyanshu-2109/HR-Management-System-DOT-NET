-- Comprehensive fix for all remaining column mismatches in HRManagementDB
USE HRManagementDB;

-- Drop and recreate Section table
IF OBJECT_ID('Section', 'U') IS NOT NULL DROP TABLE Section;
CREATE TABLE [Section] (
    [SecID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Section_Name] varchar(50) NULL
);

-- Drop and recreate Division table
IF OBJECT_ID('Division', 'U') IS NOT NULL DROP TABLE Division;
CREATE TABLE [Division] (
    [DivID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [DivName] varchar(50) NULL,
    [CID] int NULL,
    CONSTRAINT [FK_Division_Company] FOREIGN KEY ([CID]) REFERENCES [Company]([CID])
);

-- Drop and recreate Grade table
IF OBJECT_ID('Grade', 'U') IS NOT NULL DROP TABLE Grade;
CREATE TABLE [Grade] (
    [GID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Grade_Name] varchar(50) NULL,
    [Basic_Salary] money NULL
);

-- Drop and recreate Benefit table
IF OBJECT_ID('Benefit', 'U') IS NOT NULL DROP TABLE Benefit;
CREATE TABLE [Benefit] (
    [Benefit_ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Benefit_Type] varchar(50) NULL
);

-- Drop and recreate Employee_Type table
IF OBJECT_ID('Employee_Type', 'U') IS NOT NULL DROP TABLE Employee_Type;
CREATE TABLE [Employee_Type] (
    [EmployeeType_ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Employee_Types] varchar(50) NULL
);

-- Insert sample data for Section
INSERT INTO [Section] ([Section_Name]) VALUES ('Development'), ('Testing'), ('Support'), ('Administration');

-- Insert sample data for Division
INSERT INTO [Division] ([DivName], [CID]) VALUES ('Software Development', 1), ('Quality Assurance', 1), ('Human Resources', 1);

-- Insert sample data for Grade
INSERT INTO [Grade] ([Grade_Name], [Basic_Salary]) VALUES ('Grade A', 50000.00), ('Grade B', 40000.00), ('Grade C', 30000.00);

-- Insert sample data for Benefit
INSERT INTO [Benefit] ([Benefit_Type]) VALUES ('Health Insurance'), ('Dental Insurance'), ('Life Insurance'), ('Retirement Plan');

-- Insert sample data for Employee_Type
INSERT INTO [Employee_Type] ([Employee_Types]) VALUES ('Full Time'), ('Part Time'), ('Contract'), ('Intern');

PRINT 'All remaining schema issues fixed!';