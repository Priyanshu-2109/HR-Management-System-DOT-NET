-- HR Management System Database Creation Script
-- This script creates all tables required for the Human Resource Management System

USE HRManagementDB;

-- Create Company table
CREATE TABLE [Company] (
    [CID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [CName] varchar(50) NULL,
    [Location] varchar(50) NULL
);

-- Create Department table
CREATE TABLE [Department] (
    [DID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [DName] varchar(50) NULL
);

-- Create Designation table
CREATE TABLE [Designation] (
    [DesId] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [DesName] varchar(50) NULL
);

-- Create Section table
CREATE TABLE [Section] (
    [SID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [SName] varchar(50) NULL
);

-- Create Division table
CREATE TABLE [Division] (
    [DivID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [DivName] varchar(50) NULL,
    [CID] int NULL,
    CONSTRAINT [FK_Division_Company] FOREIGN KEY ([CID]) REFERENCES [Company]([CID])
);

-- Create Grade table
CREATE TABLE [Grade] (
    [GID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Grade] varchar(50) NULL,
    [Basic_Salary] decimal(18,2) NULL
);

-- Create Benefit table
CREATE TABLE [Benefit] (
    [Benefit_ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Benefit_Type] varchar(50) NULL
);

-- Create Employee_Type table
CREATE TABLE [Employee_Type] (
    [EmployeeType_ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Employee_Types] varchar(50) NULL
);

-- Create Employee table
CREATE TABLE [Employee] (
    [EmpID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Name] varchar(50) NULL,
    [Father_Name] varchar(50) NULL,
    [Mother_Name] varchar(50) NULL,
    [DOB] datetime NULL,
    [Gender] varchar(10) NULL,
    [Nationality] varchar(50) NULL,
    [Maritual_status] varchar(20) NULL,
    [Religion] varchar(50) NULL,
    [Mobile] varchar(20) NULL,
    [Email] varchar(100) NULL,
    [Home_phone] varchar(20) NULL,
    [Present_address] varchar(200) NULL,
    [parmanent_address] varchar(200) NULL,
    [DID] int NULL,
    [DesId] int NULL,
    [SecID] int NULL,
    [DivID] int NULL,
    [Benefit_ID] int NULL,
    [EmployeeType_ID] int NULL,
    [GID] int NULL,
    [Gross_Salary] decimal(18,2) NULL,
    CONSTRAINT [FK_Employee_Department] FOREIGN KEY ([DID]) REFERENCES [Department]([DID]),
    CONSTRAINT [FK_Employee_Designation] FOREIGN KEY ([DesId]) REFERENCES [Designation]([DesId]),
    CONSTRAINT [FK_Employee_Section] FOREIGN KEY ([SecID]) REFERENCES [Section]([SID]),
    CONSTRAINT [FK_Employee_Division] FOREIGN KEY ([DivID]) REFERENCES [Division]([DivID]),
    CONSTRAINT [FK_Employee_Benefit] FOREIGN KEY ([Benefit_ID]) REFERENCES [Benefit]([Benefit_ID]),
    CONSTRAINT [FK_Employee_Employee_Type] FOREIGN KEY ([EmployeeType_ID]) REFERENCES [Employee_Type]([EmployeeType_ID]),
    CONSTRAINT [FK_Employee_Grade] FOREIGN KEY ([GID]) REFERENCES [Grade]([GID])
);

-- Create Attendence table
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

-- Create SalaryHead table
CREATE TABLE [SalaryHead] (
    [SID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [SalHead] varchar(50) NULL,
    [Amount] decimal(18,2) NULL,
    [EmpID] int NULL,
    CONSTRAINT [FK_SalaryHead_Employee] FOREIGN KEY ([EmpID]) REFERENCES [Employee]([EmpID])
);

-- Create SalaryHistory table
CREATE TABLE [SalaryHistory] (
    [Sal_ID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Basic_Salary] decimal(18,2) NULL,
    [Houes_allowance] decimal(18,2) NULL,
    [Medical_allowance] decimal(18,2) NULL,
    [Conveyance_allowance] decimal(18,2) NULL,
    [Gross_Salary] decimal(18,2) NULL,
    [Provident_Fund] decimal(18,2) NULL,
    [Net_Salary] decimal(18,2) NULL,
    [Month] varchar(20) NULL,
    [Year] varchar(10) NULL,
    [EmpID] int NULL,
    CONSTRAINT [FK_SalaryHistory_Employee] FOREIGN KEY ([EmpID]) REFERENCES [Employee]([EmpID])
);

-- Create Promotion table
CREATE TABLE [Promotion] (
    [ProID] int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Promoted_Date] datetime NULL,
    [Old_Designation] varchar(50) NULL,
    [New_Designation] varchar(50) NULL,
    [Old_Salary] decimal(18,2) NULL,
    [New_Salary] decimal(18,2) NULL,
    [Old_Grade] varchar(50) NULL,
    [New_Grade] varchar(50) NULL,
    [Remark] varchar(200) NULL,
    [EmpID] int NULL,
    CONSTRAINT [FK_Promotion_Employee] FOREIGN KEY ([EmpID]) REFERENCES [Employee]([EmpID])
);

-- Create Transfer_Info table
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

-- Insert some sample data
INSERT INTO [Company] ([CName], [Location]) VALUES 
('TechCorp Solutions', 'New York'),
('Digital Innovations Ltd', 'California');

INSERT INTO [Department] ([DName]) VALUES 
('Human Resources'),
('Information Technology'),
('Finance'),
('Marketing'),
('Operations');

INSERT INTO [Designation] ([DesName]) VALUES 
('Software Engineer'),
('Senior Software Engineer'),
('Team Lead'),
('Project Manager'),
('HR Manager'),
('Finance Manager');

INSERT INTO [Section] ([SName]) VALUES 
('Development'),
('Testing'),
('Support'),
('Administration');

INSERT INTO [Division] ([DivName], [CID]) VALUES 
('Software Development', 1),
('Quality Assurance', 1),
('Human Resources', 1);

INSERT INTO [Grade] ([Grade], [Basic_Salary]) VALUES 
('Grade A', 50000.00),
('Grade B', 40000.00),
('Grade C', 30000.00);

INSERT INTO [Benefit] ([Benefit_Type]) VALUES 
('Health Insurance'),
('Dental Insurance'),
('Life Insurance'),
('Retirement Plan');

INSERT INTO [Employee_Type] ([Employee_Types]) VALUES 
('Full Time'),
('Part Time'),
('Contract'),
('Intern');

PRINT 'HR Management Database schema created successfully!'