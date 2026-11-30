USE Fulepriceanalysis;
GO
SELECT*FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)];
select COUNT(*)as Total_records from dbo.[Petrol_Diesel_Cleaned_Structure (1)]
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS Missing_State,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS Missing_City,
    SUM(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS Missing_Date,
    SUM(CASE WHEN Petrol_Price_L IS NULL THEN 1 ELSE 0 END) AS Missing_Petrol,
    SUM(CASE WHEN Diesel_Price_L IS NULL THEN 1 ELSE 0 END) AS Missing_Diesel
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)];
SELECT
    State, City, Date,
    COUNT(*) AS Duplicate_Count
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY State, City, Date
HAVING COUNT(*) > 1;
SELECT
    AVG(Petrol_Price_L) AS Average_Petrol_Price,
    AVG(Diesel_Price_L) AS Average_Diesel_Price
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)];
select
 state,
 avg(petrol_price_L)as avg_petrol_price
 from dbo.[Petrol_Diesel_Cleaned_Structure (1)]
 group by state
 order by avg_petrol_price DESC;
 SELECT TOP 1
    State,
    AVG(Petrol_Price_L) AS Avg_Petrol_Price
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY State
ORDER BY Avg_Petrol_Price DESC;
SELECT TOP 1
    State,
    AVG(Petrol_Price_L) AS Avg_Petrol_Price
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY State
ORDER BY Avg_Petrol_Price ASC;
SELECT TOP 1
    State,
    AVG(Diesel_Price_L) AS Avg_Diesel_Price
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY State
ORDER BY Avg_Diesel_Price DESC;
SELECT TOP 1
    State,
    AVG(Diesel_Price_L) AS Avg_Diesel_Price
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY State
ORDER BY Avg_Diesel_Price ASC;
SELECT
    Month,
    AVG(Petrol_Price_L) AS Avg_Petrol_Price,
    AVG(Diesel_Price_L) AS Avg_Diesel_Price
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY Month
ORDER BY MIN(Date);
SELECT
    State,
    AVG(Petrol_Price_L) AS Avg_Petrol,
    AVG(Diesel_Price_L) AS Avg_Diesel,
    AVG(Petrol_Price_L - Diesel_Price_L) AS Price_Difference
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY State
ORDER BY Price_Difference DESC;
SELECT
    Year,
    Quarter,
    AVG(Petrol_Price_L) AS Avg_Petrol_Price,
    AVG(Diesel_Price_L) AS Avg_Diesel_Price
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
GROUP BY Year, Quarter
ORDER BY Year, Quarter;
WITH StateRanking AS
(
    SELECT
        State,
        AVG(Petrol_Price_L) AS Avg_Petrol_Price,
        RANK() OVER (
            ORDER BY AVG(Petrol_Price_L) DESC
        ) AS Price_Rank
    FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
    GROUP BY State
)
SELECT *
FROM StateRanking
ORDER BY Price_Rank;
WITH DieselRanking AS
(
    SELECT
        State,
        AVG(Diesel_Price_L) AS Avg_Diesel_Price,
        RANK() OVER (
            ORDER BY AVG(Diesel_Price_L) DESC
        ) AS Price_Rank
    FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)]
    GROUP BY State
)
SELECT *
FROM DieselRanking
WHERE Price_Rank <= 5
ORDER BY Price_Rank;
SELECT
    COUNT(DISTINCT State) AS Total_States,
    COUNT(DISTINCT City) AS Total_Cities,
    COUNT(*) AS Total_Records,
    MIN(Date) AS Start_Date,
    MAX(Date) AS End_Date,
    ROUND(AVG(Petrol_Price_L), 2) AS Overall_Avg_Petrol,
    ROUND(AVG(Diesel_Price_L), 2) AS Overall_Avg_Diesel
FROM dbo.[Petrol_Diesel_Cleaned_Structure (1)];