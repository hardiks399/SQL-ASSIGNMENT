
--Assignment 1
---1) Create two Databases Name :- Brands , and  Products

create database Brand
create database Products

---2) Create two tables in SQL Server  name  as ITEMS_Table in Brands database and PRODUCT_Table in Products database.

use Brand

Create table ITEMS_Table (Item_id int , Item_description varchar(max) , vendor_not int, vendor_name varchar(max),bottle_size int , bottle_price varchar(max))

select * from ITEMS_Table
use Products

create table PRODUCT_Table (Product_id int , Country  varchar(Max),Product varchar(max), Unit_sold decimal(10,02),Manufacturing_PRice varchar(max) ,sals_Price varchar(max),Gross_sale varchar(max),
sales varchar(max) ,COGS varchar(max), Profit varchar(max), Date date , Month_num int, Montn_name varchar(max), year int)

select * from PRODUCT_Table

--3)  After Creating both the tables Add records in that tables (records are available above)

insert into ITEMS_Table Values (1,'Travis Hasse Apple Pie',305,'Mhw Ltd',750,'$9.77'),
(2,'D''aristi Xtabentun',391,'Anchor Distilling (preiss Imports)',750,'$14.12'),
(3,'Hiram Walker Peach Brandy',370,'Pernod Ricard Usa/austin Nichols',1000,'$6.50'),
(4,'Oak Cross Whisky',305,'Mhw Ltd',750,'$25.33'),
(5,'Uv Red(cherry) Vodka',380,'Phillips Beverage Company',200,'$1.97'),
(6,'Heaven Hill Old Style White Label',259,'Heaven Hill Distilleries Inc',750,'$6.37'),
(7,'Hyde Herbal Liqueur',194,'Fire Tail Brands Llc',750,'$5.06'),
(8,'Dupont Calvados Fine Reserve',403,'Robert Kacher Selections',750,'$23.61')

insert into PRODUCT_Table Values (1,'Canada','Carretera',1618.5,'$3.00','$20.00','$32,370','$32,370','$32,370','$16.185','01-01-2014',1,'January',2014),
(2,'Germany',' Carretera',1321,'$3.00','$20.00','$26.420','$26.420','$13.210','$13.210','01-01-2014',1,'January',2015),
(3,'France',' Carretera',2178,'$3.00','$15.00','$32.670','$32,670','$21.780','$10,890','01-06-2014',6,'June',2016),
(4,'Germany',' Carretera',888,'$3.00','$15.00','$13,320','$13,320','$8,880','$4,440','01-06-2014',6,'June',2017),
(5,'Mexico',' Carretera ',2470,'$3.00','$15.00','$37,050','$37,050','$24,700','$12,350','01-06-2014',6,'June',2018),
(6,'Germany','Carretera',1513,'$3.00','$350.00','$5,29,550','$5,29,550','$3,93,380.00','$1,36,170.00','01-12-2014',12,'December',2019),
(7,'Germany',' Montana ',921,'$5.00','$15.00','$13,815','$13,815','$9,210','$4,605','01-03-2014',3,'MArch',2020),
(8,'Canada',' Montana ',2518,'$5.00','$12.00','$30,216','$30,216','$7,554','$22,662','01-06-2014',6,'June',2021)

--4) Delete those product having the Units Sold 1618.5 , 888 and 2470.


delete from PRODUCT_Table where unit_sold in (1618.50,888,2470);

---5) DROP the table and Create it again.

use Brand

drop table ITEMS_Table--Drop table query

Create table ITEMS_Table (Item_id int , Item_description varchar(max) , vendor_not int, vendor_name varchar(max),bottle_size int , bottle_price varchar(max))---- Create table query
insert into ITEMS_Table Values (1,'Travis Hasse Apple Pie',305,'Mhw Ltd',750,'$9.77'),
(2,'D''aristi Xtabentun',391,'Anchor Distilling (preiss Imports)',750,'$14.12'),
(3,'Hiram Walker Peach Brandy',370,'Pernod Ricard Usa/austin Nichols',1000,'$6.50'),
(4,'Oak Cross Whisky',305,'Mhw Ltd',750,'$25.33'),
(5,'Uv Red(cherry) Vodka',380,'Phillips Beverage Company',200,'$1.97'),
(6,'Heaven Hill Old Style White Label',259,'Heaven Hill Distilleries Inc',750,'$6.37'),
(7,'Hyde Herbal Liqueur',194,'Fire Tail Brands Llc',750,'$5.06'),
(8,'Dupont Calvados Fine Reserve',403,'Robert Kacher Selections',750,'$23.61')

select * from ITEMS_Table

drop table ITEMS_Table
use Products

create table PRODUCT_Table (Product_id int , Country  varchar(Max),Product varchar(max), Unit_sold decimal(10,02),Manufacturing_PRice varchar(max) ,sals_Price varchar(max),Gross_sale varchar(max),
sales varchar(max) ,COGS varchar(max), Profit varchar(max), Date date , Month_num int, Montn_name varchar(max), year int)

insert into PRODUCT_Table Values (1,'Canada','Carretera',1618.5,'$3.00','$20.00','$32,370','$32,370','$32,370','$16.185','01-01-2014',1,'January',2014),
(2,'Germany',' Carretera',1321,'$3.00','$20.00','$26.420','$26.420','$13.210','$13.210','01-01-2014',1,'January',2015),
(3,'France',' Carretera',2178,'$3.00','$15.00','$32.670','$32,670','$21.780','$10,890','01-06-2014',6,'June',2016),
(4,'Germany',' Carretera',888,'$3.00','$15.00','$13,320','$13,320','$8,880','$4,440','01-06-2014',6,'June',2017),
(5,'Mexico',' Carretera ',2470,'$3.00','$15.00','$37,050','$37,050','$24,700','$12,350','01-06-2014',6,'June',2018),
(6,'Germany','Carretera',1513,'$3.00','$350.00','$5,29,550','$5,29,550','$3,93,380.00','$1,36,170.00','01-12-2014',12,'December',2019),
(7,'Germany',' Montana ',921,'$5.00','$15.00','$13,815','$13,815','$9,210','$4,605','01-03-2014',3,'MArch',2020),
(8,'Canada',' Montana ',2518,'$5.00','$12.00','$30,216','$30,216','$7,554','$22,662','01-06-2014',6,'June',2021)

select * from PRODUCT_Table

---Intermediate Questions
----Big Table :--
--1) Find the Total Sale Price  and  Gross Sales 

SELECT SUM(CAST(REPLACE(REPLACE(Sales, '$', ''), ',', '') AS DECIMAL(15,2))) AS Total_Sales,
    SUM(CAST(REPLACE(REPLACE(Gross_Sale, '$', ''), ',', '') AS DECIMAL(15,2))) AS Total_Gross_Sales FROM PRODUCT_Table;

select * from ITEMs_Table
select * from PRODUCT_Table

---2) In which year we have got the highest sales--- 
SELECT CAST( REPLACE(REPLACE(sales, '$', ''), ',', '') AS clean_amount,
    COUNT(*) AS total_entries FROM PRODUCT_Table
GROUP BY REPLACE(REPLACE(sales, '$', ''), ',', '')
ORDER BY CAST(REPLACE(REPLACE(sales, '$', ''), ',', '') AS INT);

SELECT top 1 YEAR as SaleYear, SUM(CAST(REPLACE(REPLACE(Gross_sale, '$', ''), ',', '') AS DECIMAL(18,2))) AS TotalSales
FROM PRODUCT_Table
GROUP BY YEAR
ORDER BY TotalSales DESC;


---5) Which item id having the bottle_price of $ 5.06


select * from ITEMS_Table where bottle_price='$5.06'


--Advance Questions:--
--1) Apply INNER  , FULL OUTER , LEFT JOIN types on both the table 


	------
	SELECT   IT.Item_id, IT.Item_descriptioN,IT.Vendor_name, ST.product,ST.Gross_sale FROM Brand.dbo.ITEMs_Table AS IT
INNER JOIN 
   Products.dbo.Product_Table AS ST    ON IT.Item_Id = ST.Product_Id
------------------------------------------
		SELECT     IT.Item_id,IT.Item_description, ST.product,ST.sals_Price,FROM Brand.dbo.ITEMs_Table AS IT
FULL OUTER JOIN 
   Products.dbo.Product_Table AS ST   ON IT.Item_Id = ST.Product_Id

	------LEFT JOIN---
			SELECT IT.Item_id,IT.Item_description, ST.product FROM Brand.dbo.ITEMs_Table AS IT
LEFT JOIN 
   Products.dbo.Product_Table AS ST  ON IT.Item_Id = ST.Product_Id

----	2) Apply  OUTER  ,  RIGHT JOIN , CROSS JOIN types  on both the table 
-- FULL OUTER JOIN
		SELECT IT.Item_id,IT.Item_description,ST.product,ST.sals_Price FROM Brand.dbo.ITEMs_Table AS IT
FULL OUTER JOIN 
   Products.dbo.Product_Table AS ST   ON IT.Item_Id = ST.Product_Id
	------CROSS JOIN---
	
  SELECT  A.*, B.* FROM     Brand.dbo.ITEMs_table AS A
CROSS JOIN 
    Products.dbo.PRODUCT_Table AS B;

	--3) Find the item_description and Product having the gross sales of 13,320.00
----
SELECT I.item_description, P.gross_sale FROM Brand.dbo.ITEMs_Table AS I
JOIN 
    Products.dbo.Product_Table AS P    ON I.item_id = P.Product_id
WHERE CAST(REPLACE(REPLACE(P.gross_sale, '$', ''), ',', '') AS DECIMAL(18,2)) > 13320.00;

--4)   Split the Item_description Column into Columns Item_desc1 and Item_desc2

SELECT item_id,item_description,LEFT(item_description, CHARINDEX(' ', item_description) - 1) AS item_desc1 ,
    LTRIM(RIGHT(item_description, LEN(item_description) - CHARINDEX(' ', item_description))) AS item_desc2 FROM ITEMs_table
WHERE CHARINDEX(' ', item_description) > 0;