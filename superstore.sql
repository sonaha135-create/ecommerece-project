create database superstore_analysis;
use superstore_analysis;
CREATE TABLE Superstore (
    ShipMode VARCHAR(50),
    Segment VARCHAR(50),
    Country VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    PostalCode VARCHAR(20),
    Region VARCHAR(50),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,2)
);
select count(*) as totalrecords from Superstore;
select * from Superstore limit 10;
SELECT
    SUM(ShipMode IS NULL) AS MissingShipMode,
    SUM(Segment IS NULL) AS MissingSegment,
    SUM(Country IS NULL) AS MissingCountry,
    SUM(City IS NULL) AS MissingCity,
    SUM(State IS NULL) AS MissingState,
    SUM(PostalCode IS NULL) AS MissingPostalCode,
    SUM(Region IS NULL) AS MissingRegion,
    SUM(Category IS NULL) AS MissingCategory,
    SUM(SubCategory IS NULL) AS MissingSubCategory,
    SUM(Sales IS NULL) AS MissingSales,
    SUM(Quantity IS NULL) AS MissingQuantity,
    SUM(Discount IS NULL) AS MissingDiscount,
    SUM(Profit IS NULL) AS MissingProfit
FROM Superstore;
SELECT count(*) as duplicategroups,sum(duplicatecount - 1) as extraduplicaterows from(
select 
    ShipMode,
    Segment,
    Country,
    City,
    State,
    PostalCode,
    Region,
    Category,
    SubCategory,
    Sales,
    Quantity,
    Discount,
    Profit,
    COUNT(*) AS DuplicateCount
FROM Superstore
GROUP BY
    ShipMode,
    Segment,
    Country,
    City,
    State,
    PostalCode,
    Region,
    Category,
    SubCategory,
    Sales,
    Quantity,
    Discount,
    Profit
HAVING COUNT(*) > 1) as duplicates;

create table superstore_clean as select distinct * from Superstore;

select count(*) as cleanrecords from superstore_clean;
SELECT
    MIN(Sales) AS MinSales,
    MAX(Sales) AS MaxSales,
    MIN(Quantity) AS MinQuantity,
    MAX(Quantity) AS MaxQuantity,
    MIN(Discount) AS MinDiscount,
    MAX(Discount) AS MaxDiscount,
    MIN(Profit) AS MinProfit,
    MAX(Profit) AS MaxProfit
FROM Superstore_Clean;
SELECT
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity,
    ROUND(AVG(Sales), 2) AS AverageSales
FROM Superstore_Clean;

sales & profit by category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity
FROM Superstore_Clean
GROUP BY Category
ORDER BY TotalSales DESC;
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity
FROM Superstore_Clean
GROUP BY Region
ORDER BY TotalSales DESC;
SELECT
    Category,
    SubCategory,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity
FROM Superstore_Clean
GROUP BY Category, SubCategory
ORDER BY TotalProfit DESC;

SELECT
    Discount,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity
FROM Superstore_Clean
GROUP BY Discount
ORDER BY Discount;

SELECT
    SubCategory,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity
FROM Superstore_Clean
GROUP BY SubCategory
ORDER BY TotalProfit DESC
LIMIT 10;
SELECT
    SubCategory,
    ROUND(SUM(Sales),2) AS TotalSales,
    ROUND(SUM(Profit),2) AS TotalProfit
FROM Superstore_Clean
GROUP BY SubCategory
HAVING SUM(Profit) < 0
ORDER BY TotalProfit;

SELECT
    City,
    State,
    ROUND(SUM(Sales),2) AS TotalSales,
    ROUND(SUM(Profit),2) AS TotalProfit
FROM Superstore_Clean
GROUP BY City, State
ORDER BY TotalSales DESC
LIMIT 10;
SELECT
    Category,
    ROUND(SUM(Sales),2) AS TotalSales,
    ROUND(SUM(Profit),2) AS TotalProfit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100,2) AS ProfitMargin
FROM Superstore_Clean
GROUP BY Category
ORDER BY ProfitMargin DESC;

WITH SubCategoryProfit AS (
    SELECT
        SubCategory,
        SUM(Profit) AS TotalProfit
    FROM Superstore_Clean
    GROUP BY SubCategory
)
SELECT
    SubCategory,
    ROUND(TotalProfit,2) AS TotalProfit,
    RANK() OVER (ORDER BY TotalProfit DESC) AS ProfitRank
FROM SubCategoryProfit
ORDER BY ProfitRank;
select*from Superstore_clean;

SELECT
    SUM(Sales) AS TotalSales,
    SUM(Quantity) AS TotalQuantity,
    SUM(Profit) AS TotalProfit
FROM Superstore_Clean;

SELECT
    COUNT(*) AS total,
    SUM(Quantity) AS TotalQuantity,
    MIN(Quantity) AS MinQuantity,
    MAX(Quantity) AS MaxQuantity
FROM Superstore_Clean;