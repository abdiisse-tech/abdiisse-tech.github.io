-- SSMS, SQL Server 2016+ compatibility 130+. Run in a practice database.
-- Set the path below to the extracted file, readable by the SQL Server service.
DROP TABLE IF EXISTS #orders;
SELECT j.* INTO #orders FROM OPENROWSET(BULK 'C:\delivery\orders.json', SINGLE_CLOB) AS src
CROSS APPLY OPENJSON(src.BulkColumn) WITH (
 OrderID int, City varchar(40), Vendor varchar(30), Due date, Received date,
 Ordered int, Delivered int, FreightUSD int
) AS j;
SELECT COUNT(*) AS RowsLoaded, COUNT(DISTINCT OrderID) AS UniqueOrders FROM #orders;
SELECT CONVERT(char(7),Due,126) AS Period, City, Vendor, COUNT(*) AS OrdersCount,
 SUM(CASE WHEN Received <= Due AND Delivered >= Ordered THEN 1 ELSE 0 END) AS OTIF,
 SUM(CASE WHEN Received > Due THEN 1 ELSE 0 END) AS LateOrders,
 SUM(Ordered-Delivered) AS MissingUnits, SUM(FreightUSD) AS Freight
FROM #orders GROUP BY CONVERT(char(7),Due,126), City, Vendor ORDER BY 1,2,3;
WITH scored AS (
 SELECT City,Vendor,COUNT(*) AS n,
 SUM(CASE WHEN Received <= Due AND Delivered >= Ordered THEN 1 ELSE 0 END) AS good
 FROM #orders GROUP BY City,Vendor)
SELECT *,ROUND(100.0*good/n,2) AS OTIF_pct,
 DENSE_RANK() OVER(PARTITION BY City ORDER BY 1.0*good/n DESC) AS local_rank
FROM scored ORDER BY City,local_rank;

-- Separate the overlapping reasons for missed service.
SELECT CASE WHEN Received>Due AND Delivered<Ordered THEN 'Late and short'
 WHEN Received>Due THEN 'Late only' WHEN Delivered<Ordered THEN 'Short only'
 ELSE 'On time and in full' END AS Outcome, COUNT(*) AS OrdersCount
FROM #orders GROUP BY CASE WHEN Received>Due AND Delivered<Ordered THEN 'Late and short'
 WHEN Received>Due THEN 'Late only' WHEN Delivered<Ordered THEN 'Short only'
 ELSE 'On time and in full' END;
