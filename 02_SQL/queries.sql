-- ============================================
-- Project: SADC HIV 95-95-95 Analysis
-- Description: Core analysis queries
-- ============================================

-- 1. DATABASE SETUP

-- Show databases on Device
SHOW DATABASES;

-- Use the HIV analysis database (created one first because it conflicted with other databases)
CREATE DATABASE IF NOT EXISTS hiv_analysis;
USE hiv_analysis;

-- 2. TABLE CREATION
CREATE TABLE IF NOT EXISTS SADC_HIV_2010_2023 (
    Country VARCHAR(50),
    Year INT,
    PLHIV INT,
    Know_Status INT,
    On_ART INT,
    VL_Done INT,
    VL_Suppressed INT,
    ART_Coverage DECIMAL(10,9),
    VL_Suppression_Rate DECIMAL(10,9)
);

-- Enables local file loading of the CSV
SET GLOBAL local_infile = 1;

-- 3. DATA LOADING

-- Load CSV data into the table
LOAD DATA LOCAL INFILE
    'file csv full path URL'
INTO TABLE SADC_HIV_2010_2023
FIELDS TERMINATED BY ';'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- 4. BASIC DATA EXPLORATION

-- Count total rows
SELECT COUNT(*) AS total_rows FROM SADC_HIV_2010_2023;

-- Preview the first 10 rows
SELECT * 
FROM SADC_HIV_2010_2023
ORDER BY Country, Year
LIMIT 10;

-- Show all tables
SHOW TABLES;

-- Describe table structure
DESCRIBE SADC_HIV_2010_2023;

-- Count years of data per country
SELECT Country, COUNT(*) AS Years_of_Data
FROM SADC_HIV_2010_2023
GROUP BY Country
ORDER BY Country;

-- Check data coverage over years
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT Country) AS countries,
       MIN(Year) AS min_year,
       MAX(Year) AS max_year
FROM SADC_HIV_2010_2023;

-- 5. DATA CLEANING & VALIDATION

-- Calculate rates: Diagnosed, On ART, Viral Suppression
SELECT
    Country,
    Year,
    ROUND(Know_Status / NULLIF(PLHIV,0), 3) AS Diagnosed_Rate,
    ROUND(On_ART / NULLIF(Know_Status,0), 3) AS ART_Rate,
    ROUND(VL_Suppressed / NULLIF(On_ART,0), 3) AS Viral_Suppression_Rate
FROM SADC_HIV_2010_2023
ORDER BY Country, Year;

-- Identify rows meeting 95-95-95 targets
SELECT
    Country,
    Year
FROM SADC_HIV_2010_2023
WHERE
    Know_Status / NULLIF(PLHIV,0) >= 0.95
    AND On_ART / NULLIF(Know_Status,0) >= 0.95
    AND VL_Suppressed / NULLIF(On_ART,0) >= 0.95
ORDER BY Country, Year;

-- Check gaps to 95-95-95 targets
SELECT
    Country,
    Year,
    ROUND((Know_Status / NULLIF(PLHIV,0) - 0.95) * 100, 2) AS Gap_Diagnosed,
    ROUND((On_ART / NULLIF(Know_Status,0) - 0.95) * 100, 2) AS Gap_ART,
    ROUND((VL_Suppressed / NULLIF(On_ART,0) - 0.95) * 100, 2) AS Gap_Viral_Suppression
FROM SADC_HIV_2010_2023
ORDER BY Country, Year;

-- 6. ANALYSIS: Percentages
-- Compute percentages for reporting
SELECT
    Country,
    Year,
    PLHIV,
    Know_Status,
    On_ART,
    VL_Suppressed,
    ROUND((Know_Status / NULLIF(PLHIV,0)) * 100, 2) AS Diagnosed_Percent,
    ROUND((On_ART / NULLIF(Know_Status,0)) * 100, 2) AS ART_Percent,
    ROUND((VL_Suppressed / NULLIF(On_ART,0)) * 100, 2) AS Viral_Suppression_Percent
FROM SADC_HIV_2010_2023
ORDER BY Country, Year;

-- Year-over-year ART coverage change
SELECT
    Country,
    Year,
    ROUND(ART_Coverage * 100, 2) AS ART_Percent,
    ROUND(
        (ART_Coverage - LAG(ART_Coverage) OVER (PARTITION BY Country ORDER BY Year)) * 100,
        2
    ) AS YoY_ART_Change_Percent,
    ROUND(
        COALESCE(ART_Coverage,0) * 100 - COALESCE(VL_Suppression_Rate,0) * 100,
        2
    ) AS ART_VL_Gap
FROM SADC_HIV_2010_2023
ORDER BY Country, Year;


-- 7. ANALYSIS: Latest Year Summary

-- Latest year summary per country
SELECT
    Country,
    MAX(Year) AS Latest_Year,
    ROUND(MAX(Know_Status / NULLIF(PLHIV,0)), 3) AS Diagnosed,
    ROUND(MAX(On_ART / NULLIF(Know_Status,0)), 3) AS On_ART,
    ROUND(MAX(VL_Suppressed / NULLIF(On_ART,0)), 3) AS Suppressed
FROM SADC_HIV_2010_2023
GROUP BY Country
ORDER BY Country;

-- Top-performing countries in 2023 (using a subquery to order by alias)
SELECT *
FROM (
    SELECT
        Country,
        ROUND(ART_Coverage * 100, 2) AS ART_Percent,
        ROUND(VL_Suppression_Rate * 100, 2) AS Viral_Suppression_Percent
    FROM SADC_HIV_2010_2023
    WHERE Year = 2023
) AS t
ORDER BY Viral_Suppression_Percent DESC, ART_Percent DESC;

-- 8. WIDE TABLE: ART coverage by year

SELECT
    Country,
    MAX(CASE WHEN Year = 2010 THEN ROUND(ART_Coverage*100,2) END) AS ART_2010,
    MAX(CASE WHEN Year = 2011 THEN ROUND(ART_Coverage*100,2) END) AS ART_2011,
    MAX(CASE WHEN Year = 2012 THEN ROUND(ART_Coverage*100,2) END) AS ART_2012,
    MAX(CASE WHEN Year = 2013 THEN ROUND(ART_Coverage*100,2) END) AS ART_2013,
    MAX(CASE WHEN Year = 2014 THEN ROUND(ART_Coverage*100,2) END) AS ART_2014,
    MAX(CASE WHEN Year = 2015 THEN ROUND(ART_Coverage*100,2) END) AS ART_2015,
    MAX(CASE WHEN Year = 2016 THEN ROUND(ART_Coverage*100,2) END) AS ART_2016,
    MAX(CASE WHEN Year = 2017 THEN ROUND(ART_Coverage*100,2) END) AS ART_2017,
    MAX(CASE WHEN Year = 2018 THEN ROUND(ART_Coverage*100,2) END) AS ART_2018,
    MAX(CASE WHEN Year = 2019 THEN ROUND(ART_Coverage*100,2) END) AS ART_2019,
    MAX(CASE WHEN Year = 2020 THEN ROUND(ART_Coverage*100,2) END) AS ART_2020,
    MAX(CASE WHEN Year = 2021 THEN ROUND(ART_Coverage*100,2) END) AS ART_2021,
    MAX(CASE WHEN Year = 2022 THEN ROUND(ART_Coverage*100,2) END) AS ART_2022,
    MAX(CASE WHEN Year = 2023 THEN ROUND(ART_Coverage*100,2) END) AS ART_2023
FROM SADC_HIV_2010_2023
GROUP BY Country
ORDER BY ART_2023 DESC;
