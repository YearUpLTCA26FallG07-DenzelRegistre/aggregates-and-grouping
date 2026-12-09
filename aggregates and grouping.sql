-- How many suppliers are there? Use a query!

SELECT COUNT(supplierid) 
FROM suppliers;

-- What is the sum of all the employee's salaries?

Select sum(salary)
FROM employees;

-- What is the price of the cheapest item that Northwind sells?
Select MIN(unitprice), productname
from products;

-- What is the average price of items that Northwind sells?
SELECT 
AVG(unitprice)
from products;

-- What is the price of the most expensive item that Northwind sells?
SELECT productname, Max(unitprice)
from products;

/* What is the supplier ID of each supplier and the number of items they supply?
You can answer this query by only looking at the Products table. */

SELECT Supplierid,
COUNT(Distinct productid)
from products
group by supplierid;

/* What is the category ID of each category and the average price of each item in the
category? You can answer this query by only looking at the Products table. */

select categoryid,
AVg(unitprice) 
from products
group by categoryid;

/* For suppliers that provide at least 5 items to Northwind, what is the supplier ID of
each supplier and the number of items they supply? You can answer this query
by only looking at the Products table. */

SELECT supplierid, productid,
 COUNT(productid) as item_count
 from products
 GROUP by supplierid
 HAVING count(productid) >= 5;

 /* List the product id, product name, and inventory value (unit price * units on
hand). Sort the results in descending order by value. If two or more have the
same value, order by product name.*/

SELECT productid, productname,
(unitprice * unitsinstock) as inventoryvalue
from products
ORDER BY inventoryvalue DESC,
productname;





