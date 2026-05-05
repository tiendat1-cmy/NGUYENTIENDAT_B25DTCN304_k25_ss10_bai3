create database bai3;
use bai3;

-- Bảng Khoa
CREATE TABLE Departments (
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR(100)

);

-- Bảng Hóa đơn (Kết nồi bệnh nhân và khoa)
CREATE TABLE Invoices (
Invoice_ID INT PRIMARY KEY,
Patient_ID INT,
Dept_ID INT,
Amount DECIMAL(10, 2)

);

-- bảng bệnh nhân 
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name NVARCHAR(100),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- Chèn dữ liệu mâu
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Patients VALUES (1, N'Nguyễn Văn A', 1), (2, N'Trần Thị B', 1), (3, N'Lê Văn C', 2);
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2,1000.00);

CREATE VIEW Department_Revenue_View AS
select 
    d.Dept_ID,
    d.Dept_Name,
    COUNT(distinct p.Patient_ID) as Total_Patients,
    SUM(i.Amount) as Total_Revenue
from Departments d
left join Patients p on d.Dept_ID = p.Dept_ID
left join Invoices i on p.Patient_ID = i.Patient_ID
group by d.Dept_ID, d.Dept_Name; 


SELECT * FROM Department_Revenue_View;
-- Thử sửa doanh thu 
update Department_Revenue_View 
set Total_Revenue = 999999 
where Dept_Name = 'Nội';
