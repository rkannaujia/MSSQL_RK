
--subquery=>
--Q1===>Find the product that have a price higher than the avg price of all products

SELECT * FROM [SalesDB].[Sales].[Products] 

SELECT * FROM [SalesDB].[Sales].[Products] 
where Price >(SELECT AVG(PRICE) FROM [SalesDB].[Sales].[Products])

--Main query
SELECT * FROM (
--subquery
SELECT 
ProductID, Product,Price,
AVG(Price) OVER() AS price_avg
from SalesDB.Sales.Products
) as t
WHERE Price>price_avg

--Q2=== RanK the customers based on the their total amount of sales

SELECT *,
RANK() OVER(ORDER BY Total_sales DESC) cust_rank
FROM --subquery
(SELECT 
CustomerID,
SUM(Sales) Total_sales
FROM SalesDB.Sales.Orders group by CustomerID
) as t

--Q2===Show the product IDs. names, price and total numbers of orders

--Main query
SELECT 
productID,
Product,
Price,
	--subquery
	(SELECT count(*) FROM SalesDB.Sales.Orders) AS Total_orders
FROM SalesDB.Sales.Products

--subquery (using join)

--Q3===> Show all customer details and find the total orders for each customer. (using join)
--Main query
SELECT 
c.CustomerID As customer_id,
CONCAT(FirstName,+' ',+LastName) AS customer_name,
Country,
COALESCE(o.Total_orders, 0) AS total_orders
FROM SalesDB.Sales.Customers c
--subquery
LEFT JOIN (SELECT CustomerID,COUNT(*) AS Total_orders
	FROM SalesDB.Sales.Orders group by CustomerID) o
ON c.CustomerID = o.CustomerID;

--Q4====> Find the products that have a price higher than the average price of all products
SELECT Product,
Price,
(SELECT AVG(Price) FROM SalesDB.Sales.Products) AS avg_price
FROM SalesDB.Sales.Products
WHERE Price > (SELECT AVG(Price) FROM SalesDB.Sales.Products)

-- subquery using IN Operator
--Q5====>Show the detials of orders made by customers in Germany
SELECT 
*
FROM SalesDB.Sales.Orders
WHERE CustomerID IN (SELECT CustomerID FROM SalesDB.Sales.Customers WHERE Country ='Germany')

-- subquery using ANY Operator
--Q6====>Find female employees whose salries are greater than the salries of any male employees( the female who is earning more atleast one of the male)
SELECT 
*
FROM SalesDB.Sales.Employees
WHERE Gender='F' AND Salary > ANY(SELECT Salary FROM SalesDB.Sales.Employees WHERE Gender='M')

--subquery using co-related=>subquery is dependent on main query
--Q7====> show all customer details and find the total orders for each customers 
SELECT 
*,
(SELECT count(*) FROM SalesDB.Sales.Orders o WHERE o.CustomerID = c.CustomerID) AS Total_sales
FROM SalesDB.Sales.Customers c

--subquery using exists
--Q8====>show the details of orders made by customers in Germany
SELECT *
FROM SalesDB.Sales.Orders o
WHERE EXISTs (SELECT 1 FROM SalesDB.Sales.Customers c where Country='Germany' AND o.CustomerID=c.CustomerID)