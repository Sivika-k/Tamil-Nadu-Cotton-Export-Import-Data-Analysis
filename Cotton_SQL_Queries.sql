USE cotton_trade_analysis_db;
SHOW TABLES;

SELECT COUNT(*)
FROM cotton_trade_cleaned;

USE cotton_trade_analysis_db;

SELECT * FROM cotton_trade_final
LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM cotton_trade_final;

SELECT District,
SUM(`Export Value (Rs Lakhs)`) AS Total_Export_Value
FROM cotton_trade_final
GROUP BY District
ORDER BY Total_Export_Value DESC
LIMIT 10;

SELECT District,
SUM(`Import Value (Rs Lakhs)`) AS Total_Import_Value
FROM cotton_trade_final
GROUP BY District
ORDER BY Total_Import_Value DESC
LIMIT 10;

SELECT Year,
SUM(`Export Value (Rs Lakhs)` + `Import Value (Rs Lakhs)`) AS Total_Revenue
FROM cotton_trade_final
GROUP BY Year
ORDER BY Year;

SELECT `Export Product`,
SUM(`Export Value (Rs Lakhs)`) AS Export_Value
FROM cotton_trade_final
GROUP BY `Export Product`
ORDER BY Export_Value DESC;

SELECT `Import Product`,
SUM(`Import Value (Rs Lakhs)`) AS Import_Value
FROM cotton_trade_final
GROUP BY `Import Product`
ORDER BY Import_Value DESC;

SELECT `Export State`,
SUM(`Export Value (Rs Lakhs)`) AS Export_Value
FROM cotton_trade_final
GROUP BY `Export State`
ORDER BY Export_Value DESC;

SELECT `Import State`,
SUM(`Import Value (Rs Lakhs)`) AS Import_Value
FROM cotton_trade_final
GROUP BY `Import State`
ORDER BY Import_Value DESC;

SELECT
    Year,
    SUM(`Export Value (Rs Lakhs)` + `Import Value (Rs Lakhs)`) AS Total_Revenue
FROM cotton_trade_final
GROUP BY Year
ORDER BY Year;

SELECT
    District,
    SUM(`Export Value (Rs Lakhs)`) AS Total_Export_Value
FROM cotton_trade_final
GROUP BY District
ORDER BY Total_Export_Value DESC;

SELECT
    District,
    SUM(`Import Value (Rs Lakhs)`) AS Total_Import_Value
FROM cotton_trade_final
GROUP BY District
ORDER BY Total_Import_Value DESC;

SELECT
    District,
    SUM(`Export Value (Rs Lakhs)`) AS Total_Export_Value
FROM cotton_trade_final
GROUP BY District
ORDER BY Total_Export_Value DESC;

SELECT
    Year,
    SUM(`Export Value (Rs Lakhs)` + `Import Value (Rs Lakhs)`) AS Total_Revenue
FROM cotton_trade_final
GROUP BY Year
ORDER BY Year;

SELECT
    Year,
    SUM(`Export Value (Rs Lakhs)` + `Import Value (Rs Lakhs)`) AS Total_Revenue
FROM cotton_trade_raw
GROUP BY Year
ORDER BY Year;

SELECT
    District,
    SUM(`Export Value (Rs Lakhs)`) AS Total_Export_Value
FROM cotton_trade_raw
GROUP BY District
ORDER BY Total_Export_Value DESC;

SELECT
    District,
    SUM(`Export Quantity (Tonnes)`) AS Total_Export_Quantity,
    SUM(`Export Value (Rs Lakhs)`) AS Total_Export_Value
FROM cotton_trade_raw
GROUP BY District
ORDER BY Total_Export_Value DESC;

SELECT
    District,
    SUM(`Import Value (Rs Lakhs)`) AS Total_Import_Value
FROM cotton_trade_raw
GROUP BY District
ORDER BY Total_Import_Value DESC;

SELECT
    District,
    SUM(`Export Value (Rs Lakhs)`) AS Total_Export_Value
FROM cotton_trade_raw
GROUP BY District
ORDER BY Total_Export_Value DESC;