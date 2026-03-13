SELECT * FROM [custmer table]

##CHECK DUPLICATED

SELECT customer_OrderID,count(*)
FROM [custmer table]
GROUP BY customer_OrderID
HAVING COUNT(*)>1;


###checknull

SELECT*
FROM [custmer table]
where CustomerName is null;

SELECT City
FROM [custmer table]
where City is null;

ALTER table [custmer table]
add years int;

update [custmer table]
set years=year(OrderDate)

ALTER TABLE [custmer table]
add months int;

update [custmer table]
set months=month(OrderDate);

alter table [custmer table]
add day int;

update [custmer table]
set day=day(OrderDate);

select * from [custmer table]

##table 2
SELECT * from [company table1]

##check duplicate

select OrderID ,count(*)
from [company table1]
group by OrderID
HAVING count(*)>1;

select *
from [company table1]
where ProductName is null;

## do project 

select * from [custmer table]
select * from [company table1]
## kpi
  1total customer?
  
  SELECT count(CustomerID)AS total_customer
  FROM [custmer table];

  ##revenue

 SELECT ROUND(sum(TotalAmount),2)AS TOTAL_REVENUE
 FROM [company table1];
 
 ##total orders

 SELECT SUM(Quantity) as total_orders
 FROM [company table1];

 ## revenue_per orders

 SELECT  ROUND((sum(TotalAmount)/sum(Quantity)),2)as order_by_revenue
 from [company table1];

 ##PROFIT

 SELECT round(sum(TotalAmount)-(SUM(UnitPrice)+sum(Quantity)),2)as profit
 from [company table1]

 ##revenueper customer

 select round((
 sum(c.TotalAmount)/count(o.CustomerID)),2)as revenu_per_customer
 from [custmer table] o
 inner join [company table1]c on o.customer_OrderID= c.OrderID
  
  ##total delivery

  SELECT count(*) as order_delivered
  FROM [company table1]
   WHERE OrderStatus='Delivered';

##total cancelled

SELECT COUNT(*) as order_cancelled
FROM [company table1]
Where OrderStatus='cancelled';

##total returend

select count(*) as order_returend
from [company table1]
where OrderStatus='Returned';

## total pending

select count(*) as pending
from [company table1]
where OrderStatus='Pending';

##total_shipping

SELECT COUNT(*)as orders_shipping
FROM [company table1]
WHERE OrderStatus='Shipped';

##chart 

top_ten_product?

select top 10
ProductName,round(sum(TotalAmount),2) as top_10_product
from [company table1]
group by ProductName
order by sum(TotalAmount) desc;

##Revenue by category
 
select Category,
 round(sum(TotalAmount),2) as revenu_by_category
 from[company table1]
 group by Category
 order by sum(TotalAmount) desc;

 ##Revenue by payment method

 select PaymentMethod,round(sum(TotalAmount),2)as revenue_by_payment
 from [company table1]
 group by PaymentMethod
 order by sum(TotalAmount);

 ##Revenue by country

 select o.Country,
 round(sum(c.TotalAmount),2)as country_by_revenue
 from [custmer table]o
 join [company table1]c 
 on o.customer_OrderID=c.OrderID
  group by o.Country

##Top customers

select top 50 o.CustomerName,
round(sum(c.TotalAmount),2)as tpo_50_customer
from [custmer table]o
join [company table1]c
on o.customer_OrderID=c.OrderID
group by o.CustomerName
order by sum(c.TotalAmount) desc

##Orders per customer

select CustomerID,
count(customer_OrderID) as order_per_customer
from [custmer table]
group by CustomerID;

## Customers with more than 5 order

select CustomerID,
count(customer_OrderID) as order_5
from [custmer table]
group by CustomerID
having count(customer_OrderID)>5;

##Monthly sales

select MONTH(o.OrderDate) as monthly,
round(sum(c.Totalamount),2) as revenue
from [custmer table]o
join [company table1]c
on o.customer_OrderID=c.OrderID
group by MONTH(o.OrderDate) 
order by sum(c.Totalamount) desc;

##Yearly revenue

select year(o.OrderDate) as yearly,
round(sum(c.Totalamount),2) as revenue
from [custmer table]o
join [company table1]c
on o.customer_OrderID=c.OrderID
group by year(o.OrderDate) 
order by sum(c.Totalamount) desc;

##Delivered orders revenue

select round(sum(TotalAmount),2) delivered_revenue
from [company table1]
where OrderStatus='Delivered'

##First order date

SELECT MIN(OrderDate) AS first_order
FROM [custmer table];


##Average quantity sold

SELECT AVG(Quantity) AS avg_quantity
FROM [company table1];











  


 
 





