-- INSERT
use company;
-- Q1. Insert a new category called 'Electronics'.
INSERT into categories (CategoryName, Description)
values('Electronics', 'Electronics Devices');


-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

insert into Suppliers(SupplierID, SupplierName, ContactName, Address ,City, PostalCode, Country,Phone)
values ('31', 'Tech Supplies', 'null', 'null','null','null', 'Germany' , 'null');

-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
insert into Orders(`OrderID`,`CustomerID`,`EmployeeID`,`OrderDate`,`ShipperID`)

values(10445, (select CustomerID from Customers where CustomerName = 'Alfreds Futterkiste'),1, CURDATE(), 3 );

-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

update Customers
set Country = 'Sweden' , City = 'Stockholm'
where CustomerName = 'Around the Horn' and CustomerID = 4;


-- Q5. Increase the price of all products in the Dairy Products category by 100%.

update Products
set Price = Price * 2
where CategoryID = (select CategoryID from Categories
where CategoryName = 'Dairy Products');


-- DELETE

-- Q6. Delete the category 'Electronics'.

set SQL_SAFE_UPDATES = 0;
delete from Categories 
where CategoryName = 'Electronics';


-- Q7. Delete orders for CustomerID = 69.



