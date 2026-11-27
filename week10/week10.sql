use company;
#1) Shows the customer locations.
CREATE VIEW view_customer_locations AS
SELECT CustomerName, Country FROM Customers;

SELECT * FROM  view_customer_locations;

#2) Total quantity ordered for each product.

CREATE VIEW view_product_sales AS
SELECT p.ProductName, sum(od.Quantity) AS TotalQuantity
FROM orderdetails od
JOIN products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName;

SELECT * FROM view_product_sales
WHERE TotalQuantity < 159;

#3) Countries With the Most Customers.

CREATE VIEW view_customer_country_count AS
SELECT country, COUNT(*) AS TotalCustomers FROM customers
GROUP BY Country
ORDER BY TotalCustomers DESC;

SELECT * FROM view_customer_country_count;


#4) Orders with Shipper Information.

CREATE VIEW view_order_shipper AS
SELECT o.OrderID, o.OrderDate, c.CustomerName, s.ShipperName
FROM Orders o
JOIN Customers c ON o.CustomerId = c.CustomerID
JOIN Shippers s ON s.ShipperID = o.ShipperID;

SELECT ShipperName, COUNT(*) AS OrderCount
FROM view_order_shipper
GROUP BY ShipperName
ORDER BY OrderCount DESC;

SELECT * FROM view_order_shipper;