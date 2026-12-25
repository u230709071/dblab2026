-- INSERT
use company;

-- Q1. Insert a new category called 'Electronics'.

INSERT INTO Categories (CategoryName, Description)
VALUES ('Electronics','Electronic Devices');



-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

INSERT INTO Suppliers (SuplierID, SupplierName, ContactName, Address, City, PostalCode, Phone)
VALUES (30, 'Tech Supplies', 'null', 'null', 'null', 'Germany', 'null');






-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
VALUES (10445,
    (SELECT CustomerID FROM Customers WHERE CustomerName = 'Alfreds Futterkiste'),
    1, curdate(), 3
);




-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

UPDATE customers
SET Country = 'Sweden'
WHERE CustomerName = 'Around the Horn';



-- Q5. Increase the price of all products in the Dairy Products category by 100%.
UPDATE products
SET price = price*2
WHERE CategoryID = (
    SELECT CategoryID 
    FROM Categories 
    WHERE CategoryName = 'Dairy Products'
);


-- DELETE

-- Q6. Delete the category 'Electronics'.

DELETE FROM categories
WHERE CategoryName = 'Electronics';



-- Q7. Delete orders for CustomerID = 69.
DELETE FROM orders 
WHERE CustomerID = 69;
