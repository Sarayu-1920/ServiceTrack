-- Databricks notebook source
-- MAGIC %md
-- MAGIC # SQL 04 - CASE, CTEs, Subqueries

-- COMMAND ----------

SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## CASE

-- COMMAND ----------

-- Categorize repair cost
SELECT
    base.job_id,
    base.customer_name,
    base.actual_cost,
    CASE
        WHEN base.actual_cost IS NULL THEN 'Not Available'
        WHEN base.actual_cost >= 10000 THEN 'High'
        WHEN base.actual_cost >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS Cost_Category
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Check repair delivery status
SELECT
    base.job_id,
    base.customer_name,
    base.promised_date,
    base.completed_date,
    CASE
        WHEN base.completed_date IS NULL THEN 'Pending'
        WHEN base.completed_date > base.promised_date THEN 'Delayed'
        ELSE 'On Time'
    END AS Delivery_Status
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Common Table Expressions (CTEs)

-- COMMAND ----------

-- CTE to calculate average repair cost by brand
WITH BrandRepairCost AS (
    SELECT
        base.brand,
        AVG(base.actual_cost) AS Average_Repair_Cost
    FROM servicetrack_catalog.servicetrack.gold_base_model AS base
    WHERE base.actual_cost IS NOT NULL
    GROUP BY base.brand
)
SELECT *
FROM BrandRepairCost
ORDER BY Average_Repair_Cost DESC;

-- COMMAND ----------

-- CTE to identify high-cost repairs
WITH HighCostRepairs AS (
    SELECT
        base.job_id,
        base.customer_name,
        base.brand,
        base.actual_cost
    FROM servicetrack_catalog.servicetrack.gold_base_model AS base
    WHERE base.actual_cost > 8000
)
SELECT *
FROM HighCostRepairs
ORDER BY actual_cost DESC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Subqueries

-- COMMAND ----------

-- Repairs costing more than the overall average
SELECT
    base.job_id,
    base.customer_name,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost >
(
    SELECT AVG(actual_cost)
    FROM servicetrack_catalog.servicetrack.gold_base_model
    WHERE actual_cost IS NOT NULL
);

-- COMMAND ----------

-- Customers with the maximum repair cost
SELECT
    base.customer_name,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost =
(
    SELECT MAX(actual_cost)
    FROM servicetrack_catalog.servicetrack.gold_base_model
    WHERE actual_cost IS NOT NULL
);

-- COMMAND ----------

-- MAGIC %md
-- MAGIC # Summary
-- MAGIC This notebook contains queries to:
-- MAGIC - Use CASE to create conditional columns.
-- MAGIC - Use Common Table Expressions (CTEs) to simplify complex queries.
-- MAGIC - Use subqueries to compare and filter data using results from another query.

-- COMMAND ----------

