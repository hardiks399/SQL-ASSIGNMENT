--Q1) Create   Database Name as Order_Stores_Data 

Create database Order_Store_Data

use Order_Store_Data
--Q2) Create two Table names as Orders_Table and Stores_Table

Create table Order_Table  (OrderDate date,Region varchar(max),Rep  varchar(max), Order_Item varchar(Max),Units int,	Unit_Cost Decimal,Total_Price Decimal,Order_Id int)

Create table Store_Table(Store_Id int,StoreType Varchar(max),Assortment int,CompetitionDistance int,Month int,Year int,PromoInterval varchar(max))

select * from Order_Table
select * from Store_Table

--Q3) Insert All records present here in the Orders_table and Stores_Table.

insert into Order_Table values ('1-6-21','East','Aruna','Pencil',95, 1.99, 189.05,1),
('1-23-21','Central','Kivell','Eraser',50,19.99,999.50 ,2),
('2-9-21','Central','Ganesh',' ',36, 4.99,179.64,3),
('2-26-21','Central','Payal',' ',27,19.99,539.73,4),
('3-15-21','West','Sorvino',' ',56,2.99,167.44,5),
('4-1-21','East','Hitesh','Pencil',60, 4.99,299.40,6),
('4-18-21','Central','Akshita',' ',75,1.99,149.25,7),
('5-5-21','Central','Ruchika','Books',90,4.99,449.10,8),
('5-22-21','West','Surbhi',' ',32,1.99,63.68,9),
('6-8-21','East','Jones','Suitcase',60,8.99,539.40,10)

insert into Store_Table values (1,'c',47,1270,9,2008,'Jan'),
(2,'a',11,570,11,2007,'Feb'),
(3,'a',11,14130,12,2006,'Mar'),
(4,'c',20,620,9,2009,' '),
(5,'a',40,29910,4,2015,'May'),
(6,'a',17,310,12,2013,'June'),
(7,'a',34,24000,4,2013,' '),
(8,'a',44,7520,10,2014,'Aug'),
(9,'a',36,2030,8,2000,' '),
(10,'a',34,3160,9,2009,'Oct')

---Q3) Make Order_Id  Column as Primary Key.---- 


alter table Order_Table add constraint order_id Primary key(Order_Id);



ALTER TABLE Order_Table
ALTER COLUMN Order_id int not NULL;


---Q4) Add one Column Name  as Store_Names and insert the records given above in Stores table.
select * from Store_Table

update Store_Table set Store_names='Car' where Store_Id=1
update Store_Table set Store_names='Bikes' where Store_Id=2
update Store_Table set Store_names='Hardware' where Store_Id=3
update Store_Table set Store_names='Electrics' where Store_Id=4
update Store_Table set Store_names='Fibers' where Store_Id=5
update Store_Table set Store_names='Elastics' where Store_Id=6
update Store_Table set Store_names='Books' where Store_Id=7
update Store_Table set Store_names='Shoes' where Store_Id=8
update Store_Table set Store_names='Clothes' where Store_Id=9
update Store_Table set Store_names='Scraps' where Store_Id=10


---Q5) Make Stored_Id as a Foreign Key with reference too Orders_Table ----to check forign key goto table and click on key

select * from Order_Table
select * from Store_Table

ALTER TABLE Store_table
ADD CONSTRAINT fk_oder_if
FOREIGN KEY (Store_id)
REFERENCES Order_Table(Order_id);

---Q6) Update the missing  records in the Order_item Column in Order_table missing records are given in this sheet

update order_table set Order_item='Compass' where order_id=3
update order_table set Order_Item='Torch' where order_id=4
update order_table set Order_Item='Phone' where order_id=5
update order_table set Order_Item='Laptop' where order_id=7
update order_table set Order_Item='Box' where order_id=9


--Q7) Update the missing records in the PromoInterval Column in Stores Table.

update Store_Table set PromoInterval='June' where Store_Id=4

update Store_Table set PromoInterval='July' where Store_Id=7

update Store_Table set PromoInterval='August' where Store_Id=9

---Q8) Rename the column name  of Assortment to Store_Nos in Stores_Table.-- ///dout

exec sp.rename 'order_Table.Order_Item', 'new.New_item','column'; 

--Q9) Rename the column name  of Order_Item to Item_name  and Rep Column as Customers_name in Orders_Table.
select * from Order_Table


--Q10) Sort the Unit Cost of Orders_table in Descding order and Total column in Ascending order.

select * from Order_Table
order by Unit_Cost desc

select * from Order_Table
order by Total_Price 

--Q11) Convert Customers_name to Cus_Name  and find how many  Cus_Name in each region.  /// dout???

exec sp_rename 'Order_table.Order_Item', 'new.Item_name','column'

exec sp_rename 'Order_table.new.Item_name', 'New.Order_item','column'

exec sp_rename 'Order_Table.new.Item_name', 'cus_name', 'column'

select destinct New.Item_name, region * from Order_Table

---Q12) Find the sum of Total_Price Column and Unit Cost  in Orders_Table 

select sum(unit_cost) as 'Total Unit cost', sum(Total_price) 'Total Price' from Order_Table


---Q13) Show me OrderDate  , Unit Cost  , StoreType and Year in One table and names that table as Order_Stores_Table.
select * from Order_Table
select * from Store_Table

SELECT Order_Table.OrderDate,Order_Table.Region, Order_Table.Unit_Cost,Store_Table.Year
FROM Order_Table
JOIN Store_Table ON Order_Table.Order_Id = Store_Table.Store_Id;


--Q14)  Give me Order_Item  and Region whose Order_Id is 4 , 5, 6 ,9

select * from Order_Table

select * from Order_Table where Order_Id in (4,5,6,9);

--Q15) Show me year  whose ComptetitionDistance is 29910  , 310 , 3160   

select CompetitionDistance,Year from Store_Table where CompetitionDistance in (29910,310,3160)


--Q16)  Give me that Item_name whose  Total_Price is greater than 200 and less than 400

select * from Order_Table where Total_Price>200 and 400<Total_Price


--Q17) Rename the CompetitionDistance as CD and find the total CD in Stores_Table.//// Dout???


exec sp_rename 'Store_table.CompetitionDistance', 'CD','column'

select SUM(CD) ' Total Distance' from Store_Table

--Q18) What is the Total Count of Stores_Type and CD columns

select COUNT(new.item_name) from Order_Table

drop table Order_Table; --- Drop table not possible  because it is referenced by a FOREIGN KEY constraint.

--Q19) Apply the Cross Join in  Orders_Table and Stores_Table.

SELECT Order_Table.new.Item_name , Store_Table.Store_Id
FROM Store_Table
CROSS JOIN order_table
WHERE Order_table.Order_ID=Store_Table.Store_Id;

select * from Store_Table


---Q20) DROP both the databases // only one database there order_ store_data//// dout

drop database Order_Store_Data
