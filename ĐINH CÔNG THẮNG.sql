CREATE DATABASE CompanyDB;
USE CompanyDB;
CREATE TABLE Employees(
EmployeesID INT Primary Key AUTO_INCREMENT,
FirstName VARCHAR(50) Not Null,
LastName VARCHAR(50) Not Null
);
USE CompanyDB;
-- Thêm cột Heridate (date)
ALTER TABLE Employees
ADD COLUMN Heridate date;
-- Thêm cột Salary (INT)
ALTER TABLE Employees
ADD COLUMN Salary INT;
SELECT * FROM Employees;
USE CompanyDB;
INSERT INTO Employees(Firstname,Lastname,HeriDate,Salary) VALUES
('Nguyễn','Văn An','2023-03-15',15000000),
('Trần','Thị Út','2022-10-19',10000000),
('Phạm','Văn Nghĩa','2020-09-10',30000000);
SELECT * FROM Employees;
USE CompanyDB;
SELECT * FROM Employees;
-- Cập nhật lương của nhân viên có Employees = 2
UPDATE Employees 
SET Salary = 4800
WHERE EmployeesID = 2;
-- Cập nhật nhân viên HireDate của nhân viên có First Name = 'David'
UPDATE Employees
SET HeriDate ='2021-08-01'
WHERE FirstName ='David';
USE CompanyDB;
-- Xoá nhân viên có EmployeesID = 1
DELETE FROM Employees 
WHERE EmployeesID = 1;
-- Xoá tất cả nhân viên có lương < 5000
DELETE FROM Employees 
WHERE Salary < 5000;
SELECT * FROM Employees
USE CompanyDB;
-- 1. Hiển thị toàn bộ nhân viên 
SELECT *
FROM Employees;
-- 2. Hiển thị nhân viên có Salary>5000
SELECT * 
FROM Employees
WHERE Salary > 5000;
-- 3. Hiển thị nhân viên sắp xếp theo HireDate giảm dần(mới nhất trước)
SELECT *
FROM Employees
ORDER BY HireDate DESC;
SELECT 
	Employees
    COUNT(phongban) as soluong
from Employees 
;

 SELECT
       Employees,
       AVG(salary) as Luongtrungbinh
from employees;

SELECT
      Employees
 from employees 
 where avg(salary) > 5000
 ;