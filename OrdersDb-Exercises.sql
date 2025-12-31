Tables : Orders, OrderDetails, Products, Suppliers, Shippers and Employees 

-- 'Joins'
1.	Get the firstname and lastname of the employees who placed orders between 15th August,1996 and 15th August,1997 .
    Query : Select a.FirstName , a.LastName 
            From Employees a
            Join Orders o On a.EmployeeID = o.EmployeeID
            Where o.OrderDate Between '1996-08-14' And '1997-08-16' ; 
        Observation : Use YYYY-MM-DD format in SQL Server.

2.	Get the distinct EmployeeIDs who placed orders before 16th October,1996 . 
    Query : Select DISTINCT a.EmployeeID
            From Employees a 
            Join Orders o On a.EmployeeID = o.EmployeeID
            Where o.OrderDate < '1996-11-16' ; 

3.	How many products were ordered in total by all employees between  13th of January,1997 and 16th of April,1997.
    Query : Select Count(*) as total_products 
            From Products p
            Join  OrderDetails od On p.ProductID = od.ProductID 
            Join Orders o On od.OrderID = o.OrderID 
            Where o.OrderDate Between '1997-01-12' And '1997-04-17' ;

4.	What is the total quantity of products for which Anne Dodsworth placed orders between  13th of January,1997 and 16th of April,1997.
    Query : Select Sum(Quantity) as total_quantity
            From Products p 
            Join OrderDetails od On p.ProductId = od.ProductID 
            Join Orders o On od.OrderID = o.OrderId 
            Join Employees e On o.EmployeeID = e.EmployeeID 
            Where e.FirstName = 'Anne' 
                    And e.LastName = 'Dodsworth'
                    And o.OrderDate Between '1997-01-12' And '1997-04-17' ;

5.	How many orders have been placed in total by Robert King.
    Query : Select Count(*) as total_Orders 
            From Orders o 
            Join Employees e On o.EmployeeID = e.EmployeeID 
            Where e.FirstName = 'Robert' And e.LastName = 'King' ;

6.	How many products have been ordered by  Robert King between  15th August,1996 and 15th August,1997.
    Query : Select Count(*) as total_Prodcuts
            From Products p 
            Join OrderDetails od On p.ProductId = od.ProductID 
            Join Orders o On od.OrderID = o.OrderId 
            Join Employees e On o.EmployeeID = e.EmployeeID 
            Where e.FirstName = 'Robert' 
                    And e.LastName = 'King'
                    And o.OrderDate Between '1996-08-14' And '1997-08-16' ;

7.	I want to make a phone call to the employees to wish them on the occasion of Christmas who placed orders between  13th of January,1997 and 16th of April,1997. I want the EmployeeID, Employee Full Name, HomePhone Number.
    Query : Select DISTINCT 
                    e.EmployeeID , 
                    e.FirstName + ' ' + e.LastName As fullname ,
                    e.HomePhone 
            From Employees e
            Join Orders o On e.EmployeeID = o.EmployeeID 
            Where o.OrderDate >= '1997-01-13' And o.OrderDate <= '1997-04-16' ;

8.	Which product received the most orders. Get the products ID and Name and number of orders it received.
    Query : Select TOP 1
                    p.ProductId , 
                    p.ProductName ,
                    Count(*) as total_orders
            From Products p
            Join OrderDetails od On p.ProductID = od.ProductID 
            Join Orders o On od.OrderID = o.OrderID 
            Group By p.ProductID , p.ProductName 
            Order By total_orders Desc;

9.	Which are the least shipped products. List only  the top 5 from your list.
    Query : Select Top 5 
                    p.ProductID , 
                    p.ProductName,
                    Count(*) as total_Shipped
            From Products p 
            Join OrderDetails od On p.ProductID = od.ProductID 
            Join Orders o On od.OrderID = o.OrderID 
            Join Shippers s On o.ShipperID = s.ShipperID 
            Group By p.ProductID , p.ProductName 
            Order By total_Shipped ;

10.	What is the total price that is to be paid by Laura Callahan for the order  placed on 13th of January,1997.
    Query : Select  Sum(od.Quantity) as total_price
            From OrderDetails od 
            Join Orders o On od.OrderID = o.OrderID 
            Join Employees e On o.EmployeeID = e.EmployeeID 
            Where e.FirstName = 'Laura'  
                    And e.LastName = 'Callahan' 
                    And o.OrderDate = '1997-01-13' ;

11.	How many number of unique employees placed orders for Gorgonzola Telino or Gnocchi di nonna Alice or Raclette Courdavault or Camembert Pierrot in the month January,1997 .
    Query : Select Count(DISTINCT e.EmployeeID) As num_employee 
            From Employees e 
            Join Orders o On e.EmployeeID = o.EmployeeID
            Join OrderDetails od On o.OrderID = od.OrderID 
            Join Products p On od.ProductID = p.ProductID 
            Where p.ProductName in ('Camembert Pierrot','Raclette Courdavault','Gnocchi di nonna Alice','Gorgonzola Telino')
                        And Year(o.OrderDate) = 1997 And MONTH(o.OrderDate) = 1 ;

12.	What is the full name of the employees who ordered Tofu between 13th of January,1997 and  30th of January,1997.
    Query : Select e.FirstName + ' ' + e.LastName as Fullname
            From Employees e
            Join Orders o On e.EmployeeID = o.EmployeeID 
            Join OrderDetails od On o.OrderID = od.OrderID 
            Join Products p On od.ProductID = p.ProductID 
            Where p.ProductName = 'Tofu' And o.OrderDate Between '1997-01-12' And '1997-01-30' ;

13.	What is the age of the employees in months and years who placed orders during the month of August. Get employeeID and full name as well.
    Query : Select DISTINCT e.EmployeeID , 
		            e.FirstName + ' ' + e.LastName as FullName ,
                    Year(CAST(GETDATE() AS DATE)) - year(e.BirthDate) As age_in_year,
                    (Month(Cast(GetDate() As Date)) - Month(e.BirthDate)) + ( Year(CAST(GETDATE() AS DATE)) - year(e.BirthDate) ) * 12  As age_in_months
            From Employees e 
            Join Orders o On e.EmployeeID = o.EmployeeID 
            Where o.OrderDate >= '1997-08-01'
                        AND o.OrderDate < '1997-09-01';

14.	Get all the shippers name and the number of orders they shipped . 
    Query : Select s.CompanyName ,
                    Count(*) As num_orders
            From Shippers s
            Join Orders o On s.ShipperID = o.ShipperID 
            Group By s.CompanyName;

15.	Get the all shippers name and the number of products they shipped.
    Query : Select s.CompanyName ,
                    Count(*) As num_products
            From Shippers s
            Join Orders o On s.ShipperID = o.ShipperID
            Join OrderDetails od On o.OrderId = od.OrderID
            join Products p On od.ProductID = p.ProductId
            Group By s.CompanyName;

16.	Which shipper has bagged most orders. Get the shippers id, name and the number of orders.
    Query : Select TOP 1 s.ShipperID , 
                    s.CompanyName,
                    Count(s.shipperId) As num_orders 
            From Shippers s
            Join Orders o On s.ShipperID = o.ShipperID
            Group By s.CompanyName , s.ShipperID
            Order By num_orders Desc ;

17.	Which shipper supplied the most number of products between 10th August,1996 and 20th September,1998. Get the shippers name and the number of products.
    Query : Select Top 1 s.CompanyName ,
                    Count(*) As num_products
            From Shippers s 
            Join Orders o On s.ShipperID = o.ShipperID
            Join OrderDetails od On o.OrderId = od.OrderID
            join Products p On od.ProductID = p.ProductId
            Where o.ShippedDate Between '1996-08-10' And '1998-09-20' 
            Group By s.CompanyName;

18.	Which employee didnt order any product 4th of April 1997.
    Query : Select * From Employees e 
            Left Join Orders o 
                        On e.EmployeeID = o.EmployeeID 
                        And o.OrderDate = '1997-04-04'  
            Where o.EmployeeID is null ;

19.	How many products where shipped to Steven Buchanan.
    Query : Select Count(DISTINCT p.ProductID) as num_products 
            From Products p
            Join OrderDetails od On p.ProductID = od.ProductID 
            Join Orders o On od.OrderID = o.OrderID 
            Join Employees e On o.EmployeeID = e.EmployeeID 
            Where e.FirstName = 'Steven' And e.LastName = 'Buchanan';

20.	How many orders where shipped to Michael Suyama by Federal Shipping.
    Query : Select Count(DISTINCT o.OrderID) As num_orders 
            From Orders o 
            Join Employees e On o.EmployeeID = e.EmployeeID
            Join Shippers s On o.ShipperID = s.ShipperID 
            Where e.FirstName = 'Michael' And e.LastName = 'Suyama' And s.CompanyName = 'Federal Shipping';

21.	How many orders are placed for the products supplied from UK and Germany.
    Query : Select Count(Distinct od.OrderId ) As total_orders
            From OrderDetails od 
            Join Products p On od.ProductID = p.ProductID 
            Join Suppliers s  On p.SupplierID = s.SupplierID 
            Where s.Country in ('UK','Germany');

22.	How much amount Exotic Liquids received due to the order placed for its products in the month of January,1997.
    Query : Select Sum(od.UnitPrice * od.Quantity  - (od.UnitPrice * od.Quantity) * od.Discount ) as amount
            From OrderDetails od
            Join Products p On od.ProductID = od.ProductID 
            Join Suppliers s On p.SupplierID = s.SupplierID 
            Join Orders o On od.OrderID = o.OrderId 
            Where o.OrderDate >= '1997-01-01' And o.OrderDate < '1997-02-01' And s.CompanyName = 'Exotic Liquids';

23.	In which days of January, 1997, the supplier Tokyo Traders havent received any orders.
    Query : Select Distinct Day(o.OrderDate) As no_orders_day
            From Orders o
            Left Join OrderDetails od On o.OrderID = od.OrderID
            Left Join Products p On od.ProductID = p.ProductID
            Left Join Suppliers s On p.SupplierID = s.SupplierID
                                And s.CompanyName = 'Tokyo Traders'
            Where o.OrderDate >= '1997-01-01'
                And o.OrderDate < '1997-02-01'
                And s.SupplierID Is null;

24.	Which of the employees did not place any order for the products supplied by Ma Maison in the month of May.
    Query : Select Distinct e.EmployeeID , e.FirstName , e.LastName 
            From Employees e
            Left Join Orders o On e.EmployeeID = o.EmployeeID 
                                And o.OrderDate >= '1997-03-01' 
                                And o.OrderDate < '1997-04-01'
            Left Join OrderDetails od On o.OrderID = od.OrderID 
            Left Join Products p On od.ProductID = p.ProductID
            Left Join Suppliers s ON p.SupplierID = s.SupplierID 
                                    And s.CompanyName = 'Ma Maison'
            Where s.SupplierID is Null ;

25.	Which shipper shipped the least number of products for the month of September and October,1997 combined.
    Query : Select Top 1 s.CompanyName , Count(*) as num_products
            From Shippers s
            Join Orders o On o.ShipperID = s.ShipperID
                        And Month(o.OrderDate) in (9,10) And Year(o.OrderDate) = 1997
            Group By s.CompanyName 
            Order By num_products ;

26.	What are the products that werent shipped at all in the month of August, 1997.
    Query : Select Distinct p.ProductName , p.ProductID
            From Products p
            Left Join OrderDetails od On p.ProductID = od.ProductID
            Left Join Orders o On od.OrderID = o.OrderID 
                                AND o.OrderDate >= '1997-08-01'
                                AND o.OrderDate <  '1997-09-01'
            Left Join Shippers s On o.ShipperID = s.ShipperID
            Where o.OrderID is null;

27.	What are the products that werent ordered by each of the employees. List each employee and the products that he didnt order.
    Query : Select  
                Distinct 
                e.EmployeeID, e.FirstName, e.LastName, p.ProductID, p.ProductName 
            From Employees e 
            Cross Join Products p
            Left Join Orders o
                On o.EmployeeID = e.EmployeeID
            Left Join OrderDetails od
                On od.OrderID = o.OrderID
                And od.ProductID = p.ProductID
            Where od.OrderID Is Null
            Order By e.EmployeeID, p.ProductID;

28.	Who is busiest shipper in the months of April, May and June during the year 1996 and 1997.
    Query : Select Top 1 s.CompanyName , Count(*) as num_products
            From Shippers s
            Join Orders o On o.ShipperID = s.ShipperID
                        And Month(o.OrderDate) in (4,5,6) And Year(o.OrderDate) in(1996,1997)
            Group By s.CompanyName 
            Order By num_products Desc;

29.	Which country supplied the maximum products for all the employees in the year 1997.
    Query : Select Top 1 s.Country , Count(*) as num_products
            From Suppliers s
            Join products p On s.SupplierID = p.SupplierID 
            Group By s.Country
            Order By num_products Desc;

30.	What is the average number of days taken by all shippers to ship the product after the order has been placed by the employees.
    Query : Select Avg(DATEDIFF(Day,OrderDate,ShippedDate)) As avg_days_to_ship
            From Orders;

31.	Who is the quickest shipper of all.
    Query : Select Top 1 s.CompanyName, 
                    Avg(DATEDIFF(Day,o.OrderDate,o.ShippedDate)) As avg_days_to_ship
            From Shippers s
            Join Orders o On s.ShipperID = o.ShipperID 
            Group By s.CompanyName 
            Order By avg_days_to_ship ; 

32.	Which order took the least number of shipping days. Get the orderid, employees full name,number of products,  number of days  took to ship and shipper company name.
    Query :Select Top 1 o.OrderId ,
                    e.FirstName + ' ' + e.LastName As emp_full_name ,
                    s.CompanyName , 
                    Count(od.ProductID) as num_products
                    DATEDIFF(Day,o.OrderDate , o.ShippedDate) As num_days,
            From Orders o
            Join Employees e On o.EmployeeID = e.EmployeeID
            Join OrderDetails od On o.OrderID = od.OrderID 
            Join Shippers s On o.ShipperID = s.ShipperID
            Where o.ShippedDate  is Not null
            Group By 
                    o.OrderDate , o.OrderID , o.ShippedDate , e.FirstName, e.LastName , s.CompanyName
            Order By num_days;


-- 'Unions'
1.	Which orders took the least number and maximum number of shipping days. 
    Get the orderid, employees full name, number of products, number of days  taken to ship the product and shipper company name.
    Use 1 and 2 in the final result set to distinguish the 2 orders.
    Query : Select *
            From (
                Select Top 1 
                    o.OrderId,
                    e.FirstName + ' ' + e.LastName As emp_full_name,
                    s.CompanyName,
                    Count(od.ProductID) As num_products,
                    DATEDIFF(DAY, o.OrderDate, o.ShippedDate) As num_days
                From Orders o
                Join Employees e On o.EmployeeID = e.EmployeeID
                Join OrderDetails od On o.OrderID = od.OrderID
                Join Shippers s On o.ShipperID = s.ShipperID
                Where o.ShippedDate Is Not Null
                Group By
                    o.OrderId, o.OrderDate, o.ShippedDate,
                    e.FirstName, e.LAstName, s.CompanyName
                Order By num_days Asc
            ) As Fastest

            Union All  

            From ( 
                Select Top 1 
                    o.OrderId,
                    e.FirstName + ' ' + e.LastName As emp_full_name,
                    s.CompanyName,
                    Count(od.ProductID) As num_products,
                    DATEDIFF(DAY, o.OrderDate, o.ShippedDate) As num_days
                From Orders o
                Join Employees e On o.EmployeeID = e.EmployeeID
                Join OrderDetails od On o.OrderID = od.OrderID
                Join Shippers s On o.ShipperID = s.ShipperID
                Where o.ShippedDate Is Not Null
                Group By
                    o.OrderId, o.OrderDate, o.ShippedDate,
                    e.FirstName, e.LAstName, s.CompanyName
                Order By num_days Desc
            ) As Slowest ;

2. Which is cheapest and the costliest of products purchased in the second week of October,1997. Get the product ID, product Name and unit price. 
    Use 1 and 2 in the final result set to distinguish the 2 products.
    Query : Select  * 
            From (
                Select Top 1 p.ProductId ,
                        p.ProductName ,
                        p.UnitPrice
                From Products p
                Join OrderDetails od On p.ProductID = od.ProductID 
                Join Orders o On od.OrderID = o.OrderId 
                Where o.OrderDate >= '1997-11-08' And o.OrderDate <= '1997-11-14'
                Group By p.ProductID ,p.ProductName,p.UnitPrice 
                Order By p.UnitPrice  
                ) As Cheapest

            Union All

            Select  * 
            From (
                Select Top 1 p.ProductId ,
                        p.ProductName ,
                        p.UnitPrice
                From Products p
                Join OrderDetails od On p.ProductID = od.ProductID 
                Join Orders o On od.OrderID = o.OrderId 
                Where o.OrderDate >= '1997-11-08' And o.OrderDate <= '1997-11-14'
                Group By p.ProductID ,p.ProductName,p.UnitPrice 
                Order By p.UnitPrice Desc 
                ) As Costliest ;

 
-- 'Case'
1.	Find the distinct shippers who are to ship the orders placed by employees with IDs 1, 3, 5, 7
    Show the shippers name as "Express Speedy" if the shippers ID is 2 and "United Package" if the shippers ID is 3 and " Shipping Federal" if the shippers ID is 1.
    Query : Select Distinct 
                    Case 
                        When s.ShipperID = 1 Then 'Shipping Federal' 
                        When s.ShipperID = 2 Then 'Express Speedy'
                        When s.ShipperID = 3 Then 'United Package'
                        Else 'Others'
                    End As 'shipper_name',
                    e.EmployeeID
            From Shippers s
            Join Orders o On s.ShipperID = o.ShipperID 
            Join Employees e On o.EmployeeID = e.EmployeeID 
            Where e.EmployeeID in (1,3,5,7)  ;