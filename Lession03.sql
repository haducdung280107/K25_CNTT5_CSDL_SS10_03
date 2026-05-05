-- Bảng Khoa 
CREATE TABLE Departments ( 
Dept_ID INT PRIMARY KEY, 
Dept_Name VARCHAR(100)
);
-- Bảng Hóa đơn (Kết nỗi bệnh nhân và khoa) 
CREATE TABLE Invoices ( 
Invoice_ID INT PRIMARY KEY, 
Patient_ID INT, 
Dept_ID INT,
Amount DECIMAL(10, 2) 
);
-- Chèn dữ liệu mẫu 
INSERT INTO Departments VALUES (1, 'Nội' ), (2, 'Ngoại' ); 
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

create view Department_Revenue_View as
select d.Dept_Name,i.Amount
from Invoices i
join Departments d
on i.Dept_ID=d.Dept_ID
where Amount>200.00
with check option;

select * from Department_Revenue_View;

update Invoices
set Amount=100.00
where Patient_ID=3;