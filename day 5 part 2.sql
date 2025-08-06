--Display the SalesOrderID, ShipDate of the SalesOrderHeader table (Sales schema) to show SalesOrders that occurred within the period ‘7/28/2002’ and ‘7/29/2014’
select salesorderid , shipdate 
from sales.SalesOrderHeader 
where DueDate between '7/28/2002' and '7/29/2014'
--1.Display only Products(Production schema) with a StandardCost below $110.00 (show ProductID, Name only)
select p.productID,p.Name 
from Production.Product p join Production.ProductCostHistory c
on p.ProductID=c.ProductID 
where c.StandardCost < 110
--2.Display ProductID, Name if its weight is unknown
select productID,Name 
from Production.Product
where weight is null
--3.Display all Products with a Silver, Black, or Red Color
select productID,Name ,color
from Production.product 
where color in ('silver','Black','Red')
--4.Display any Product with a Name starting with the letter B
select ProductID,name 
from Production.Product 
where name like 'B%'
--5.Run the following Query and Then write a query that displays any Product description with underscore value in its description
UPDATE Production.ProductDescription
SET Description = 'Chromoly steel_High of defects'
WHERE ProductDescriptionID = 3
select Description
from Production.ProductDescription 
where Description like ('%[_]%')
--6.Calculate sum of TotalDue for each OrderDate in Sales.SalesOrderHeader table for the period between  '7/1/2001' and '7/31/2014'
select orderDate ,sum(totaldue) as total_due  
from Sales.SalesOrderHeader 
where OrderDate between '7/1/2001' and '7/31/2014'
group by OrderDate 
--Display the Employees HireDate (note no repeated values are allowed)
select distinct hiredate 
from HumanResources.Employee
--Calculate the average of the unique ListPrices in the Product table
select AVG(distinct listPrice)  as average_ListPrices
from Production.Product
--9.Display the Product Name and its ListPrice within the values of 100 and 120 the list should has the following format "The [product name] is only! [List price]" (the list will be sorted according to its ListPrice value)
select name , listPrice ,CONCAT('the ',name,'is only !',CONVERT(varchar(30),ListPrice)) as NEw_format 
from Production.product 
where ListPrice between 100 and 200 
order by ListPrice
---
create table store_Archive ( 
rowguid varchar(300), 
name varchar(50), 
demograohics xml , 
salespersonID int )
insert into store_Archive (rowguid,name,demograohics,salespersonID) 
SELECT rowguid, Name, Demographics,salespersonID
FROM Sales.Store
--11.Using union statement, retrieve the today’s date in different styles using convert or format funtion.
SELECT FORMAT(GETDATE(), 'yyyy-MM-dd') AS FormattedDate
UNION
SELECT FORMAT(GETDATE(), 'dd/MM/yyyy')
UNION
SELECT FORMAT(GETDATE(), 'MMMM dd, yyyy')
union 
select format(getdate(),'MM-dd-yyyy')
