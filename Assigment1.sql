create database brands
create database products

USE Brands;

CREATE TABLE ITEMS_TABLE (
    Item_Id INT PRIMARY KEY,
    Item_Description VARCHAR(100),
    Vendor_No INT,
    Vendor_Name VARCHAR(100),
    Bottle_Size INT,
    Bottle_Price DECIMAL(10, 2)
);

INSERT INTO ITEMS_TABLE (Item_Id, Item_Description, Vendor_No, Vendor_Name, Bottle_Size, Bottle_Price) VALUES
(1, 'Travis Hasse Apple Pie', 305, 'Mhw Ltd', 750, 9.77),
(2, 'D''aristi Xtabentun', 391, 'Anchor Distilling (preiss Imports)', 750, 14.12),
(3, 'Hiram Walker Peach Brandy', 370, 'Pernod Ricard Usa/austin Nichols', 1000, 6.50),
(4, 'Oak Cross Whisky', 305, 'Mhw Ltd', 750, 25.33),
(5, 'Uv Red(cherry) Vodka', 380, 'Phillips Beverage Company', 200, 1.97),
(6, 'Heaven Hill Old Style White Label', 259, 'Heaven Hill Distilleries Inc.', 750, 6.37),
(7, 'Hyde Herbal Liqueur', 194, 'Fire Tail Brands Lic', 750, 5.06),
(8, 'Dupont Calvados Fine Reserve', 403, 'Robert Kacher Selections', 750, 23.61);

select * from  ITEMS_TABLE

USE Products;

CREATE TABLE PRODUCT_TABLE (
    Product_Id INT PRIMARY KEY,
    Quantity INT,
    Country VARCHAR(50),
    Product_Name VARCHAR(50),
    Units INT,
    Manufacturing_Price DECIMAL(10,2),
    Sale_Price DECIMAL(10,2),
    Gross_Sales DECIMAL(12,2),
    Profit DECIMAL(12,2),
    Date_Of_Sale DATE,
    Sale_Month VARCHAR(20),
    Sale_Year INT
);

INSERT INTO PRODUCT_TABLE (Product_Id, Quantity, Country, Product_Name, Units, Manufacturing_Price, Sale_Price, Gross_Sales, Profit, Date_Of_Sale, Sale_Month, Sale_Year) VALUES
(19, 1, 'Canada', 'Carretera', 1618, 3.00, 20.00, 32370.00, 16185.00, '2014-01-01', 'January', 2014),
(20, 2, 'Germany', 'Carretera', 1321, 3.00, 20.00, 26420.00, 13210.00, '2014-01-01', 'January', 2015),
(21, 3, 'France', 'Carretera', 2178, 3.00, 15.00, 32670.00, 10890.00, '2014-06-01', 'June', 2016),
(23, 4, 'Germany', 'Carretera', 888, 3.00, 15.00, 13320.00, 4440.00, '2014-06-01', 'June', 2017),
(24, 5, 'Mexico', 'Carretera', 2470, 3.00, 15.00, 37050.00, 12350.00, '2014-06-01', 'June', 2018),
(26, 6, 'Germany', 'Carretera', 1513, 3.00, 350.00, 529550.00, 136170.00, '2014-12-01', 'December', 2019),
(27, 7, 'Germany', 'Montana', 921, 5.00, 15.00, 13815.00, 4605.00, '2014-03-01', 'March', 2020),
(28, 8, 'Canada', 'Montana', 2518, 5.00, 12.00, 30216.00, 22662.00, '2014-06-01', 'June', 2021);

select * from PRODUCT_TABLE

--------------------------------------------------------------------------------------------------------------------

---4.Delete those product having the Units Sold 1618.5 , 888 and 2470.

USE Products;
DELETE FROM PRODUCT_TABLE
WHERE Units IN (1618.5, 888, 2470);

---5. Select all records from the ITEMS_TABLE table.

USE Brands;
SELECT * FROM ITEMS_TABLE;

--6. Select the item_description and bottle_price for all items in the ITEMS_TABLE table.

SELECT item_description, bottle_price
FROM ITEMS_TABLE;

--7. Find the item_description and bottle_price of items where bottle_price is greater than 20.
SELECT item_description, bottle_price
FROM ITEMS_TABLE
WHERE bottle_price > 20;

--8. Select Unique Country from the product_sales table

USE Products;
SELECT DISTINCT Country
FROM PRODUCT_TABLE;

--9. Count the number of Countries in the product_sales table
SELECT COUNT(DISTINCT Country) AS Total_Countries
FROM PRODUCT_TABLE;

--10. How Many Countries are there which contain the sales price between 10 to 20

SELECT COUNT(DISTINCT Country) AS Countries_With_Sale_Price_10_to_20
FROM PRODUCT_TABLE
WHERE Sale_Price BETWEEN 10 AND 20;

-------------------------------------------------
PRODUCTS_SALES_TABLE:-
-------------------------------------------------
---1. Find the Total Sale Price and Gross Sales
SELECT 
    SUM(Sale_Price) AS Total_Sale_Price,
    SUM(Gross_Sales) AS Total_Gross_Sales
FROM PRODUCT_TABLE;

--2. In which year we have got the highest sales
SELECT TOP 1 Sale_Year, SUM(Gross_Sales) AS TotalSales
FROM PRODUCT_TABLE
GROUP BY Sale_Year
ORDER BY TotalSales DESC;

Orver all group by bcs if may be year can repate then we have sum it

SELECT Sale_Year, SUM(Gross_Sales) AS TotalSales
FROM PRODUCT_TABLE
GROUP BY Sale_Year
ORDER BY TotalSales DESC;

--3. Which Product having the sales of $ 32670.00.00

SELECT *
FROM PRODUCT_TABLE
WHERE Gross_Sales = 32670.00;

--4. Which Countries lies between profit of $ 4,605 to $ 22 , 662.00

SELECT DISTINCT Country
FROM PRODUCT_TABLE
WHERE Profit BETWEEN 4605 AND 22662;

--5. Which Product Id having the sales of $ 24 , 700.00

SELECT Product_Id
FROM PRODUCT_TABLE
WHERE Profit = 24700.00;

--6. Find the total Units Sold for each Country.
SELECT Country, SUM(Units) AS Total_Units_Sold
FROM PRODUCT_TABLE
GROUP BY Country;

--7. Find the average sales for each country
SELECT Country, AVG(Sale_Price) AS Average_Sale_Price
FROM PRODUCT_TABLE
GROUP BY Country;

--8. Retrieve all products sold in 2014

SELECT *
FROM PRODUCT_TABLE
WHERE sale_year = 2014;

--9. Find the maximum Profit in the product_sales table.

SELECT MAX(Profit) AS Max_Profit
FROM PRODUCT_TABLE;


--10. Retrieve the records from product_sales where Profit is greater than the average Profit of all records.

SELECT *
FROM PRODUCT_TABLE
WHERE Profit > (SELECT AVG(Profit) FROM PRODUCT_TABLE);

--11. Find the item_description having the bottle size of 750
SELECT item_description
FROM ITEMS_TABLE
WHERE Bottle_Size = 750;

SELECT *
FROM ITEMS_TABLE
WHERE Bottle_Size = 750;

--12. Find the vendor Name having the vendor_nos 305 , 380 , 391

SELECT DISTINCT Vendor_Name
FROM ITEMS_TABLE
WHERE Vendor_No IN (305, 380, 391);

or

SELECT Vendor_Name
FROM ITEMS_TABLE
WHERE Vendor_No IN (305, 380, 391);

--13. What is total Bottle_price

SELECT SUM(Bottle_Price) AS Total_Bottle_Price
FROM ITEMS_TABLE;

--14. Make Primary Key to Item_id
ALTER TABLE ITEMS_TABLE
ADD CONSTRAINT PK_Item_Id PRIMARY KEY (Item_Id);

--15. Which item id having the bottle_price of $ 5.06

SELECT Item_Id
FROM ITEMS_TABLE
WHERE Bottle_Price = 5.06;

---------
Advance Questions:-
-------------------------------------------------------------------------------------------------------------------------------

--1. Apply INNER , FULL OUTER , LEFT JOIN types on both the table

----------Inner join- Returns only records that match in both tables:


SELECT 
    p.Product_Id,
    i.Item_Description,
    p.Country,
    p.Sale_Price,
    i.Bottle_Price
FROM 
    Products.dbo.PRODUCT_TABLE p
INNER JOIN 
    Brands.dbo.ITEMS_TABLE i
ON 
    p.Product_Id = i.Item_Id;

	here SELECT DISTINCT Product_Id FROM Products.dbo.PRODUCT_TABLE;
	SELECT DISTINCT Item_Id FROM Brands.dbo.ITEMS_TABLE;

	there is no matching Id so it showing null

	----------LEFT JOIN-Returns all records from the PRODUCT_TABLE and matching records from ITEMS_TABLE. If no match, NULL is shown for ITEMS_TABLE columns.

	SELECT 
    p.Product_Id,
    i.Item_Description,
    p.Country,
    p.Sale_Price,
    i.Bottle_Price
FROM 
    Products.dbo.PRODUCT_TABLE p
LEFT JOIN 
    Brands.dbo.ITEMS_TABLE i
ON 
    p.Product_Id = i.Item_Id;

	---3. FULL OUTER JOIN- Returns all records from both tables — matched where possible, otherwise NULL in columns from the non-matching side.

	SELECT 
    p.Product_Id AS Product_Id,
    i.Item_Id AS Item_Id,
    i.Item_Description,
    p.Country,
    p.Sale_Price,
    i.Bottle_Price
FROM 
    Products.dbo.PRODUCT_TABLE p
FULL OUTER JOIN 
    Brands.dbo.ITEMS_TABLE i
ON 
    p.Product_Id = i.Item_Id;

	
--2. Find the item_description and Product having the gross sales of 13,320.00
SELECT 
    i.Item_Description, 
    p.Product_Name
FROM 
    Products.dbo.PRODUCT_TABLE p
JOIN 
    Brands.dbo.ITEMS_TABLE i
ON 
    p.Product_Id = i.Item_Id
WHERE 
    p.Gross_Sales = 13320.00;

---3. Split the Item_description Column into Columns Item_desc1 and Item_desc2

Assumes format: "Word1 Word2" → splits by first space:

We’ll split this into two parts:

Item_desc1: the first word

Item_desc2: the remaining part

Function	                                              What it does
CHARINDEX(' ', Item_Description)	                      Finds the position of the first space ' '
LEFT(... , -1)	                                         Gets the first word before the space
SUBSTRING(... +1, ...)                                   Gets the rest of the description after space

SELECT 
    Item_Description,
    LEFT(Item_Description, CHARINDEX(' ', Item_Description) - 1) AS Item_Desc1,
    SUBSTRING(Item_Description, CHARINDEX(' ', Item_Description) + 1, LEN(Item_Description)) AS Item_Desc2
FROM 
    Brands.dbo.ITEMS_TABLE
WHERE 
    CHARINDEX(' ', Item_Description) > 0;

--4. Find the top 3 most expensive items in the ITEMS_TABLE table.
SELECT TOP 3 *
FROM Brands.dbo.ITEMS_TABLE
ORDER BY Bottle_Price DESC;

--5. Find the total Gross Sales and Profit for each Product in each Country.

SELECT 
    Product_Name,
    Country,
    SUM(Gross_Sales) AS Total_Gross_Sales,
    SUM(Profit) AS Total_Profit
FROM 
    Products.dbo.PRODUCT_TABLE
GROUP BY 
    Product_Name, Country;

--6. Find the vendor_name and item_description of items with a bottle_size of 750 and bottle_price less than 10.

SELECT 
    Vendor_Name,
    Item_Description
FROM 
    Brands.dbo.ITEMS_TABLE
WHERE 
    Bottle_Size = 750 AND Bottle_Price < 10;

--7. Find the Product with the highest Profit in 2019.

SELECT TOP 1 *
FROM Products.dbo.PRODUCT_TABLE
WHERE Sale_Year = 2019
ORDER BY Profit DESC;

--8. Retrieve the Product_Id and Country of all records where the Profit is at least twice the COGS.

COGS = Cost of Goods Sold = Manufacturing_Price × Units

SELECT 
    Product_Id, 
    Country
FROM 
    Products.dbo.PRODUCT_TABLE
WHERE 
    Profit >= 2 * (Manufacturing_Price * Units);


--9. Find the Country that had the highest total Gross Sales in 2018
SELECT TOP 1 
    Country,
    SUM(Gross_Sales) AS Total_Gross_Sales
FROM 
    Products.dbo.PRODUCT_TABLE
WHERE 
    Sale_Year = 2018
GROUP BY 
    Country
ORDER BY 
    Total_Gross_Sales DESC;

--10. Calculate the total Sales for each Month Name across all years.

SELECT 
    Sale_Month,
    SUM(Gross_Sales) AS Total_Sales
FROM 
    Products.dbo.PRODUCT_TABLE
GROUP BY 
    Sale_Month
ORDER BY 
    Total_Sales DESC;

--11. List the item_description and vendor_name for items whose vendor_nos exists more than once in the ITEMS_TABLE table.

SELECT 
    Vendor_Name,
    Item_Description,
    COUNT(*) AS totalvendor
FROM 
    Brands.dbo.ITEMS_TABLE
GROUP BY 
    Vendor_Name,
    Item_Description
HAVING 
    COUNT(*) > 1;


	0r

	SELECT 
    Item_Description,
    Vendor_Name
FROM 
    Brands.dbo.ITEMS_TABLE
WHERE 
    Vendor_No IN (
        SELECT Vendor_No
        FROM Brands.dbo.ITEMS_TABLE
        GROUP BY Vendor_No
        HAVING COUNT(*) > 1
    );

--12. Find the average Manufacturing Price for Product in each Country and only include those Country and Product combinations where the average is above 3

SELECT 
    Country,
    Product_Name,
    AVG(Manufacturing_Price) AS Avg_Manufacturing_Price
FROM 
    Products.dbo.PRODUCT_TABLE
GROUP BY 
    Country, Product_Name
HAVING 
    AVG(Manufacturing_Price) > 3;

	---Super advance Question

--1. Find the item_description and bottle_price of items that have the same vendor_name as items with Item_Id 1.
SELECT item_description, bottle_price
FROM brands.dbo.ITEMS_TABLE
WHERE vendor_name = (
    SELECT vendor_name
    FROM brands.dbo.ITEMS_TABLE
    WHERE Item_Id = 1);

--2. Create a stored procedure to retrieve all records from the ITEMS_TABLE table where bottle_price is greater than a given value

CREATE PROCEDURE GetItemsAbovePrice
    @Price DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM brands.dbo.ITEMS_TABLE
    WHERE bottle_price > @Price;
END;

--EXEC GetItemsAbovePrice @Price = 500;

--3. Create a stored procedure to insert a new record into the product_sales table.

CREATE PROCEDURE InsertProductSales
    @ProductID INT,
    @Sale_Date DATE,
    @Units_Sold INT,
    @Sale_Price DECIMAL(10,2)
AS
BEGIN
    INSERT INTO products.dbo.product_sales (ProductID, Sale_Date, Units_Sold, Sale_Price)
    VALUES (@ProductID, @Sale_Date, @Units_Sold, @Sale_Price);
END;

use -- EXEC InsertProductSales @ProductID = 101, @Sale_Date = '2025-08-04', @Units_Sold = 10, @Sale_Price = 150.00;

--4. Create a trigger to automatically update the Gross_Sales field in the product_sales table whenever Units_Sold or Sale_Price is updated.

CREATE TRIGGER trg_UpdateGrossSales
ON products.dbo.product_sales
AFTER UPDATE
AS
BEGIN
    UPDATE ps
    SET Gross_Sales = i.Units_Sold * i.Sale_Price
    FROM products.dbo.product_sales ps
    JOIN inserted i ON ps.ProductID = i.ProductID AND ps.Sale_Date = i.Sale_Date;
END;


--5. Write a query to find all item_description in the ITEMS_TABLE table that contain the word "Whisky" regardless of case.


SELECT item_description
FROM brands.dbo.ITEMS_TABLE
WHERE item_description LIKE '%Whisky%' COLLATE SQL_Latin1_General_CP1_CI_AS;

here We use COLLATE SQL_Latin1_General_CP1_CI_AS to force a case-insensitive match, 

CI = Case Insensitive

AS = Accent Sensitive

Now it will match:

"Whisky"

"WHISKY"

"whIsKy"


-OR (if using standard SQL case-insensitive default):

SELECT item_description
FROM brands.dbo.ITEMS_TABLE
WHERE LOWER(item_description) LIKE '%whisky%';

--6. Write a query to find the Country and Product where the Profit is greater than the average Profit of all products.

SELECT Country, Product_Name, Profit
FROM PRODUCT_TABLE
WHERE Profit > (SELECT AVG(Profit) FROM PRODUCT_TABLE);

--7. Write a query to join the ITEMS_TABLE and product_sales tables on a common field (e.g., vendor_nos) and select relevant fields from both tables.

/*Since current PRODUCT_TABLE does not contain Vendor_No, to do this join, 
 need to assume that Vendor_No exists in PRODUCT_TABLE. If it does, then:*/


 SELECT 
    i.Item_Description, 
    i.Vendor_Name, 
    p.Product_Name, 
    p.Country, 
    p.Profit
FROM 
    ITEMS_TABLE i
JOIN 
    PRODUCT_TABLE p ON i.Vendor_No = p.Vendor_No;

	If Vendor_No does not exist in PRODUCT_TABLE, this join won’t work unless you add that column.



/*8. Write a query to combine item_description and vendor_name
into a single string for each record in the ITEMS_TABLE table,
separated by a hyphen.*/

SELECT 
    Item_Description + ' - ' + Vendor_Name AS Item_Vendor
FROM 
    ITEMS_TABLE;

/*9. Write a query to display the bottle_price rounded to one
decimal place for each record in the ITEMS_TABLE table.*/

SELECT 
    Item_Description,
    ROUND(Bottle_Price, 1) AS Rounded_Bottle_Price
FROM 
    ITEMS_TABLE;

/*10. Write a query to calculate the number of days between the
current date and the Date field for each record in the
product_sales table.*/
SELECT 
    Product_Id,
    Country,
    Product_Name,
    Date_Of_Sale,
    DATEDIFF(DAY, Date_Of_Sale, GETDATE()) AS Days_Since_Sale
FROM 
    PRODUCT_TABLE;

select * from PRODUCT_TABLE
SELECT * FROM ITEMS_TABLE;