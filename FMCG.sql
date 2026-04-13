create database db36;
use db36;
create table FMCG (Ship_Date Date,Category varchar(200), Product_name varchar(200), Brand varchar (200),City varchar (200), Sales_Units int, Revenue int, Discount int, Which_Channel varchar (200));
insert into FMCG values ('2025-01-01', 'Beverages', 'Soft Drink', 'Coca-Cola', 'Mumbai', '120', '6000', '10', 'Retail');
insert into FMCG values ('2025-01-02', 'Snacks', 'Chips', 'Lays', 'Delhi', '200', '8000', '5', 'Online');
insert into FMCG values ('2025-01-03', 'Personal Care', 'Dove', 'Coca-Cola', 'Ahmedabad', '150', '7500', '8', 'Retail');
insert into FMCG values ('2025-01-04', 'Dairy', 'Milk', 'Amul', 'Vadodara', '300', '9000', '2', 'Retail');
insert into FMCG values ('2025-01-05', 'Household', 'Surf Excel', 'Coca-Cola', 'Surat', '180', '7200', '12', 'Online');
insert into FMCG values ('2025-01-06', 'Beverages', 'Juice', 'Tropicana', 'Pune', '140', '5600', '6', 'Retail');
insert into FMCG values ('2025-01-07', 'Snacks', 'Biscuits', 'Britannia', 'Jaipur', '220', '6600', '7', 'Online');
select * from FMCG;

#Total Revenue by Category
SELECT Category, Revenue FROM FMCG;

#Top Selling Products
SELECT * FROM FMCG WHERE Sales_Units >= 150;

#Monthly Sales Trend
SELECT Ship_Date,Sales_Units,Revenue FROM FMCG;

#City-wise Performance
SELECT Sales_Units,Discount FROM FMCG;

#Discount vs Sales impact
SELECT City,Sales_Units,Revenue FROM FMCG ORDER BY Sales_Units DESC;

#Channel comparison (Online vs Retail)
SELECT Which_Channel, COUNT(Product_name) AS Total_Products
FROM FMCG
GROUP BY Which_Channel;

#Brand performance ranking
SELECT Brand,Sales_Units FROM FMCG ORDER BY Sales_Units ASC;

#Customer demand patterns
SELECT Category,Sales_Units FROM FMCG ORDER BY Sales_Units ASC;

