-- INSERT
use company;
-- Q1. Insert a new category called 'Electronics'.
insert into Categories (CategoryName, Description)
values("Electronics", "Electronic Devices");

select * from categories; 



-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

insert into Suppliers(SupplierID, SupplierName, ContactName, Address, City, PostalCode, Country, Phone)
values(31, "Tech Supplies", "null", "null", "null", "null", "Germany", "null");

select * from Suppliers;

-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

insert into Orders(OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
values(10445, (SELECT CustomerID FROM Customers WHERE CustomerName = "Alfreds Futterkiste"), 1, curdate(), 3);

select * from orders where OrderID = 10445;


-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

update customers set country = "Sweden" where CustomerName = "Around the Horn" and CustomerID = 4;

select * from customers;


-- Q5. Increase the price of all products in the Dairy Products category by 100%.

update products set price = price * 2 where CategoryID = (SELECT CategoryID from Categories where CategoryName = "Dairy Products");

select * from products;


-- DELETE

-- Q6. Delete the category 'Electronics'.

set SQL_SAFE_UPDATES = 0;

delete from categories where CategoryName = "Electronics";

select * from categories;


-- Q7. Delete orders for CustomerID = 69.

select CustomerID, CustomerName, City, Country
from Customers where CustomerID = 69;

select o.OrderID , o.OrderDate, count(od.OrderDetailID) as DetailRows
from Orders o
join OrderDetails od on od.OrderID = o.OrderID
where o.CustomerID = 69
group by o.OrderID, o.OrderDate;

delete od from OrderDetails od
join Orders o on o.OrderID = o.OrderID
where o.CustomerID = 69;

delete from Orders where CustomerID = 69;


