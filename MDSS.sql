CREATE DATABASE MDSS;
USE MDSS;


CREATE TABLE Department (
    DepartmentCode VARCHAR(10) PRIMARY KEY,
    DepartmentName NVARCHAR(100) NOT NULL
);

CREATE TABLE Employee (
    EmployeeCode VARCHAR(10) PRIMARY KEY,
    EmployeeName NVARCHAR(100) NOT NULL,
    DepartmentCode VARCHAR(10) NOT NULL,
    FOREIGN KEY (DepartmentCode) REFERENCES Department(DepartmentCode)
);

CREATE TABLE Salary (
    SalaryID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeCode VARCHAR(10) NOT NULL,
    NumberOfWorkingDay INT CHECK (NumberOfWorkingDay >= 0),
    NumberOfDayOffWithPay INT CHECK (NumberOfDayOffWithPay >= 0),
    NumberOfDayOffWithoutPay INT CHECK (NumberOfDayOffWithoutPay >= 0),
    BasicSalary DECIMAL(12,4) CHECK (BasicSalary >= 0),
    GrossSalary DECIMAL(12,4) CHECK (GrossSalary >= 0),
    NetSalary DECIMAL(12,4) CHECK (NetSalary >= 0),
    Note NVARCHAR(255) NULL,
    FOREIGN KEY (EmployeeCode) REFERENCES Employee(EmployeeCode)
);

INSERT INTO Department (DepartmentCode, DepartmentName)
VALUES
('IT', N'Information Technology'),
('HR', N'Human Resources'),
('SALE', N'Sales');

INSERT INTO Employee (EmployeeCode, EmployeeName, DepartmentCode)
VALUES
('A1', N'Nguyễn Văn A', 'IT'),
('A2', N'Lê Thị Bình', 'IT'),
('B1', N'Nguyễn Lan', 'HR'),
('D1', N'Mai Tuấn Anh', 'HR'),
('C1', N'Hà Thị Lan', 'HR'),
('C2', N'Lê Tú Chinh', 'SALE'),
('D2', N'Trần Văn Toàn', 'HR'),
('A3', N'Trần Văn Nam', 'IT'),
('B2', N'Huỳnh Anh', 'SALE');

INSERT INTO Salary 
(EmployeeCode, NumberOfWorkingDay, NumberOfDayOffWithPay, NumberOfDayOffWithoutPay, BasicSalary, GrossSalary, NetSalary, Note)
VALUES
('A1', 22, 0, 0, 1000, 22000, 20000, NULL),
('A2', 21, 1, 0, 1200, 26400, 23000, NULL),
('B1', 20, 1, 1, 600, 13200, 12000, NULL),
('D1', 20, 1, 1, 500, 11000, 10000, NULL),
('C1', 22, 0, 0, 500, 11000, 10000, NULL),
('C2', 22, 0, 0, 1200, 26400, 23000, NULL),
('D2', 22, 0, 0, 500, 11000, 10000, NULL),
('A3', 22, 0, 0, 1200, 26400, 23000, NULL),
('B2', 21, 1, 0, 1200, 26400, 23000, NULL);


CREATE PROCEDURE sp_TotalSalaryByDepartment
AS
BEGIN
    SELECT 
        d.DepartmentCode,
        d.DepartmentName,
        SUM(s.NetSalary) AS TotalNetSalary
    FROM Salary s
        INNER JOIN Employee e ON s.EmployeeCode = e.EmployeeCode
        INNER JOIN Department d ON e.DepartmentCode = d.DepartmentCode
    GROUP BY d.DepartmentCode, d.DepartmentName
    ORDER BY d.DepartmentCode ASC;
END;

EXEC sp_TotalSalaryByDepartment;


SELECT*FROM Department;
SELECT*FROM Employee;
SELECT*FROM Salary;