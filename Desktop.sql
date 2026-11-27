use company;

#) Shows the customer locations.

create view view_customer_locations as
select CustomerName, Country from customers;

select*from view_customer_locations;


#) Total quantity ordered for each product.

select P.ProductName,
	sum(OD.Quantity) as TotalQuantity
    from OrderDetails OD
    join Products P ON OD.ProductID = P.ProductID
    
    GROUP by P.ProductName;
    select*from view_product_sales
    where TotalQuantity < 159;




#) Countries With the Most Customers.

create view view_customer_country_count as 
select
	Country,
    count(*) as TotalCustomers
from Customers
group by Country
order by TotalCustomers DESC;
SELECT *FROM view_customer_country_count;



#) Orders with Shipper Information.


create view view_order_shipper as
select 
	O.OrderID,
    O.OrderID,
    c.CustomerName,
    s.ShippperName
from Orders O
join Customers C on O.CustomerID = C.CustomerId
join Shippers S on O.ShipperId  = S.ShipperId;

select ShipperName , count(*) as OrderCount 
from view_order_shipper
group by ShipperName
order by OrderCount desc;
select*from view_order_shipper; 





