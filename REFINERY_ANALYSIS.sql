USE OilMarketIntelligence;

SELECT COUNT(*) AS total_records
FROM RefineryCapacity_Import;

SELECT TOP 10 *
FROM RefineryCapacity_Import;

SELECT COUNT(*) AS existing_records
FROM RefineryCapacity;

INSERT INTO RefineryCapacity
    (company, refinery, state, padd, capacity_unit, capacity)
SELECT
    company,
    refinery,
    state,
    padd,
    capacity_unit,
    capacity
FROM RefineryCapacity_Import;

SELECT COUNT(*) AS total_records
FROM RefineryCapacity;

SELECT TOP 10 *
FROM RefineryCapacity
ORDER BY capacity DESC;

USE OilMarketIntelligence;

SELECT COUNT(*) AS total_records
FROM RefineryUtilization;



-- Calculate the total refinery capacity in our dataset
SELECT 
    SUM(capacity) AS total_refinery_capacity
FROM RefineryCapacity;

-- Find which states have the highest total refinery capacity
SELECT 
    state,
    SUM(capacity) AS total_capacity
FROM RefineryCapacity
GROUP BY state
ORDER BY total_capacity DESC;

-- Identify the 10 largest refineries by crude-processing capacity
SELECT TOP 10
    company,
    refinery,
    state,
    capacity
FROM RefineryCapacity
ORDER BY capacity DESC;

-- Calculate total refinery capacity for each PADD region
SELECT
    padd,
    SUM(capacity) AS total_capacity
FROM RefineryCapacity
GROUP BY padd
ORDER BY total_capacity DESC;

-- Count how many refinery sites are represented in each state
SELECT
    state,
    COUNT(DISTINCT refinery) AS refinery_count
FROM RefineryCapacity
GROUP BY state
ORDER BY refinery_count DESC;

-- Calculate the average refinery capacity for each state
SELECT
    state,
    AVG(capacity) AS average_refinery_capacity
FROM RefineryCapacity
GROUP BY state
ORDER BY average_refinery_capacity DESC;

-- Identify states that have more than five refinery sites
SELECT
    state,
    COUNT(DISTINCT refinery) AS refinery_count
FROM RefineryCapacity
GROUP BY state
HAVING COUNT(DISTINCT refinery) > 5
ORDER BY refinery_count DESC;

-- Rank each refinery from largest to smallest based on capacity
SELECT
    company,
    refinery,
    state,
    capacity,
    RANK() OVER (ORDER BY capacity DESC) AS capacity_rank
FROM RefineryCapacity;

-- View the weekly refinery utilization data
SELECT TOP 10
    date,
    crude_input,
    gross_input,
    operable_capacity,
    utilization,
    unused_capacity,
    low_utilization
FROM RefineryUtilization
ORDER BY date;

-- Check the first weeks where refinery utilization data is actually available
SELECT TOP 10
    date,
    crude_input,
    gross_input,
    operable_capacity,
    utilization,
    unused_capacity,
    low_utilization
FROM RefineryUtilization
WHERE utilization IS NOT NULL
ORDER BY date;

-- Find the 10 weeks with the lowest valid refinery utilization
SELECT TOP 10
    date,
    operable_capacity,
    utilization,
    unused_capacity
FROM RefineryUtilization
WHERE utilization IS NOT NULL
ORDER BY utilization ASC;

-- Classify each week based on refinery utilization
SELECT
    date,
    operable_capacity,
    utilization,
    unused_capacity,
    CASE
        WHEN utilization < 70 THEN 'Significant'
        WHEN utilization < 80 THEN 'Moderate'
        ELSE 'Normal'
    END AS disruption_severity
FROM RefineryUtilization
WHERE utilization IS NOT NULL
ORDER BY date;

-- Identify weeks where refinery utilization was below 70 percent
SELECT
    date,
    operable_capacity,
    utilization,
    unused_capacity
FROM RefineryUtilization
WHERE utilization < 70
ORDER BY utilization ASC;

-- Identify weeks with the largest estimated unused refinery capacity
SELECT TOP 20
    date,
    operable_capacity,
    utilization,
    unused_capacity
FROM RefineryUtilization
WHERE utilization IS NOT NULL
ORDER BY unused_capacity DESC;

-- Calculate average refinery utilization by year
SELECT
    YEAR(date) AS year,
    AVG(utilization) AS average_utilization
FROM RefineryUtilization
WHERE utilization IS NOT NULL
GROUP BY YEAR(date)
ORDER BY year;

-- Calculate average unused refinery capacity by year
SELECT
    YEAR(date) AS year,
    AVG(unused_capacity) AS average_unused_capacity
FROM RefineryUtilization
WHERE unused_capacity IS NOT NULL
GROUP BY YEAR(date)
ORDER BY year;

-- Create a view summarizing refinery capacity by state and PADD
CREATE OR ALTER VIEW vw_RefineryCapacitySummary AS
SELECT
    state,
    padd,
    COUNT(DISTINCT refinery) AS refinery_count,
    SUM(capacity) AS total_capacity,
    AVG(capacity) AS average_capacity
FROM RefineryCapacity
GROUP BY state, padd;

-- Create a view containing weekly utilization and estimated unused capacity
CREATE OR ALTER VIEW vw_UtilizationAnalysis AS
SELECT
    date,
    crude_input,
    gross_input,
    operable_capacity,
    utilization,
    unused_capacity,
    low_utilization,
    CASE
        WHEN utilization < 70 THEN 'Significant'
        WHEN utilization < 80 THEN 'Moderate'
        ELSE 'Normal'
    END AS disruption_severity
FROM RefineryUtilization
WHERE utilization IS NOT NULL;

-- Verify the refinery capacity summary view
SELECT *
FROM vw_RefineryCapacitySummary
ORDER BY total_capacity DESC;

-- Verify the utilization analysis view
SELECT TOP 20 *
FROM vw_UtilizationAnalysis
ORDER BY date DESC;

-- Identify periods with the largest estimated unused refinery capacity
SELECT TOP 20
    date,
    utilization,
    operable_capacity,
    unused_capacity,
    disruption_severity
FROM vw_UtilizationAnalysis
ORDER BY unused_capacity DESC;

-- Summarize refinery utilization and unused capacity by year
SELECT
    YEAR(date) AS year,
    AVG(utilization) AS average_utilization,
    AVG(unused_capacity) AS average_unused_capacity,
    MIN(utilization) AS minimum_utilization,
    MAX(utilization) AS maximum_utilization
FROM vw_UtilizationAnalysis
GROUP BY YEAR(date)
ORDER BY year;

-- Verify that the utilization analysis view was created successfully
SELECT TOP 5 *
FROM vw_UtilizationAnalysis;

-- Create a single-row view for the total refinery capacity KPI
CREATE OR ALTER VIEW vw_TotalRefineryCapacity AS
SELECT
    SUM(capacity) AS total_refinery_capacity
FROM RefineryCapacity;

-- Verify the total refinery capacity used by the dashboard
SELECT *
FROM vw_TotalRefineryCapacity;

-- Create a SQL view for low-utilization events
-- We convert the BIT flag to INT so Power BI can SUM it

USE OilMarketIntelligence;
GO
CREATE VIEW vw_LowUtilizationAnalysis AS
SELECT
    date,
    CAST(low_utilization AS INT) AS low_utilization
FROM vw_UtilizationAnalysis;