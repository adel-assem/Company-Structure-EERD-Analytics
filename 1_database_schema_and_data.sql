-- 1. Drop the database if it already exists to start fresh
USE master;
GO
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'company_db')
BEGIN
    ALTER DATABASE company_db SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE company_db;
END
GO

-- 2. Create the Database safely
CREATE DATABASE company_db;
GO
USE company_db;
GO

-- 3. Create DEPARTMENT Table
CREATE TABLE DEPARTMENT (
    Dnumber INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL,
    Mgr_ssn CHAR(9) NULL,
    Mgr_start_date DATE NULL
);

-- 4. Create EMPLOYEE Table (Superclass)
CREATE TABLE EMPLOYEE (
    Ssn CHAR(9) PRIMARY KEY,
    Fname VARCHAR(20) NOT NULL,
    Minit CHAR(1) NULL,
    Lname VARCHAR(20) NOT NULL,
    Bdate DATE NULL,
    Address VARCHAR(100) NULL,
    Sex CHAR(1) CHECK (Sex IN ('M', 'F')),
    Salary DECIMAL(10,2) NULL,
    Super_ssn CHAR(9) NULL,
    Dno INT NULL,
    E_Role VARCHAR(20) NOT NULL,
    FOREIGN KEY (Super_ssn) REFERENCES EMPLOYEE (Ssn),
    FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dnumber)
);

-- 5. Add Manager Foreign Key Constraint
ALTER TABLE DEPARTMENT
ADD CONSTRAINT FK_Department_Manager 
FOREIGN KEY (Mgr_ssn) REFERENCES EMPLOYEE(Ssn);

-- 6. Create Subclass Tables (EERD Mapping)
CREATE TABLE SALARIED_EMPLOYEE (
    Ssn CHAR(9) PRIMARY KEY,
    Annual_Salary DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Ssn) REFERENCES EMPLOYEE(Ssn) ON DELETE CASCADE
);

CREATE TABLE HOURLY_EMPLOYEE (
    Ssn CHAR(9) PRIMARY KEY,
    Hourly_Wage DECIMAL(6,2) NOT NULL,
    FOREIGN KEY (Ssn) REFERENCES EMPLOYEE(Ssn) ON DELETE CASCADE
);

-- 7. Create Support Tables
CREATE TABLE DEPT_LOCATIONS (
    Dnumber INT,
    Dlocation VARCHAR(50),
    PRIMARY KEY (Dnumber, Dlocation),
    FOREIGN KEY (Dnumber) REFERENCES DEPARTMENT(Dnumber) ON DELETE CASCADE
);

CREATE TABLE PROJECT (
    Pnumber INT PRIMARY KEY,
    Pname VARCHAR(50) NOT NULL,
    Plocation VARCHAR(50) NULL,
    Dnum INT NULL,
    FOREIGN KEY (Dnum) REFERENCES DEPARTMENT(Dnumber)
);

CREATE TABLE WORKS_ON (
    Essn CHAR(9),
    Pno INT,
    Hours DECIMAL(5,1) NULL,
    PRIMARY KEY (Essn, Pno),
    FOREIGN KEY (Essn) REFERENCES EMPLOYEE(Ssn) ON DELETE CASCADE,
    FOREIGN KEY (Pno) REFERENCES PROJECT(Pnumber) ON DELETE CASCADE
);

CREATE TABLE DEPENDENT (
    Essn CHAR(9),
    Dependent_name VARCHAR(50),
    Sex CHAR(1) CHECK (Sex IN ('M', 'F')),
    Bdate DATE NULL,
    Relationship VARCHAR(20) NULL,
    D_Type VARCHAR(20) NULL,
    PRIMARY KEY (Essn, Dependent_name),
    FOREIGN KEY (Essn) REFERENCES EMPLOYEE(Ssn) ON DELETE CASCADE
);
GO

-- 8. Insert Departments & Locations
INSERT INTO DEPARTMENT VALUES (1, 'HR', NULL, NULL);
INSERT INTO DEPARTMENT VALUES (2, 'IT', NULL, NULL);
INSERT INTO DEPARTMENT VALUES (3, 'Finance', NULL, NULL);
INSERT INTO DEPARTMENT VALUES (4, 'Marketing', NULL, NULL);

INSERT INTO DEPT_LOCATIONS VALUES (1, 'Cairo'), (1, 'Giza'), (2, 'Alexandria'), (3, 'Cairo'), (4, 'Giza');

-- 9. Insert Projects
INSERT INTO PROJECT VALUES (10, 'AI Portal', 'Cairo', 2);
INSERT INTO PROJECT VALUES (20, 'E-Banking App', 'Giza', 3);
INSERT INTO PROJECT VALUES (30, 'HR Automation', 'Alexandria', 1);
INSERT INTO PROJECT VALUES (40, 'Data Warehouse', 'Cairo', 2);
GO

-- 10. Insert Core Employees (Including Adel, Assem, Mohamed, Basiony, Soliman)
-- Adel Assem (Salaried)
INSERT INTO EMPLOYEE VALUES ('100000001', 'Adel', 'A', 'Assem', '2003-05-12', 'Cairo', 'M', 25000, NULL, 2, 'Manager');
INSERT INTO SALARIED_EMPLOYEE VALUES ('100000001', 300000);

-- Mohamed Basiony (Hourly)
INSERT INTO EMPLOYEE VALUES ('100000002', 'Mohamed', 'M', 'Basiony', '1998-11-20', 'Giza', 'M', 18000, '100000001', 2, 'Staff');
INSERT INTO HOURLY_EMPLOYEE VALUES ('100000002', 120.50);

-- Soliman Ahmed (Salaried)
INSERT INTO EMPLOYEE VALUES ('100000003', 'Soliman', 'S', 'Hassan', '1995-02-15', 'Alexandria', 'M', 22000, '100000001', 1, 'Manager');
INSERT INTO SALARIED_EMPLOYEE VALUES ('100000003', 264000);

-- Assem Mohamed (Hourly)
INSERT INTO EMPLOYEE VALUES ('100000004', 'Assem', 'K', 'Mohamed', '2000-08-05', 'Cairo', 'M', 15000, '100000003', 3, 'Staff');
INSERT INTO HOURLY_EMPLOYEE VALUES ('100000004', 95.00);

-- Basiony Soliman (Salaried)
INSERT INTO EMPLOYEE VALUES ('100000005', 'Basiony', 'E', 'Soliman', '1992-04-30', 'Mansoura', 'M', 28000, NULL, 4, 'Manager');
INSERT INTO SALARIED_EMPLOYEE VALUES ('100000005', 336000);

-- Additional Bulk Data Setup
INSERT INTO EMPLOYEE VALUES ('100000006', 'Ahmed', 'M', 'Mansour', '1988-01-01', 'Tanta', 'M', 12000, '100000005', 4, 'Staff');
INSERT INTO HOURLY_EMPLOYEE VALUES ('100000006', 75.00);
INSERT INTO EMPLOYEE VALUES ('100000007', 'Omar', 'A', 'Samy', '1996-07-14', 'Cairo', 'M', 14000, '100000003', 1, 'Staff');
INSERT INTO SALARIED_EMPLOYEE VALUES ('100000007', 168000);
INSERT INTO EMPLOYEE VALUES ('100000008', 'Ali', 'H', 'Gaber', '1999-10-10', 'Giza', 'M', 16000, '100000001', 2, 'Staff');
INSERT INTO HOURLY_EMPLOYEE VALUES ('100000008', 85.00);
INSERT INTO EMPLOYEE VALUES ('100000009', 'Sara', 'N', 'Farahat', '2001-12-25', 'Cairo', 'F', 19000, '100000005', 4, 'Staff');
INSERT INTO SALARIED_EMPLOYEE VALUES ('100000009', 228000);
INSERT INTO EMPLOYEE VALUES ('100000010', 'Mostafa', 'O', 'Salem', '1994-03-18', 'Asyut', 'M', 13000, '100000003', 3, 'Staff');
INSERT INTO HOURLY_EMPLOYEE VALUES ('100000010', 70.00);
GO

-- 11. Assign Managers to Departments
UPDATE DEPARTMENT SET Mgr_ssn = '100000003', Mgr_start_date = '2023-01-01' WHERE Dnumber = 1;
UPDATE DEPARTMENT SET Mgr_ssn = '100000001', Mgr_start_date = '2022-05-15' WHERE Dnumber = 2;
UPDATE DEPARTMENT SET Mgr_ssn = '100000004', Mgr_start_date = '2024-02-01' WHERE Dnumber = 3;
UPDATE DEPARTMENT SET Mgr_ssn = '100000005', Mgr_start_date = '2021-10-10' WHERE Dnumber = 4;

-- 12. Project Assignments (WORKS_ON)
INSERT INTO WORKS_ON VALUES ('100000001', 10, 40.0), ('100000002', 10, 35.5), ('100000002', 40, 15.0);
INSERT INTO WORKS_ON VALUES ('100000004', 20, 25.0), ('100000006', 40, 30.0), ('100000008', 10, 20.0);

-- 13. Dependents
INSERT INTO DEPENDENT VALUES ('100000001', 'Youssef', 'M', '2015-06-01', 'Son', 'Child');
INSERT INTO DEPENDENT VALUES ('100000003', 'Mariam', 'F', '2018-09-12', 'Daughter', 'Child');
GO