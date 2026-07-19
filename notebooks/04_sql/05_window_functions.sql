-- Databricks notebook source
-- MAGIC %md
-- MAGIC # SQL 05 - Window Functions

-- COMMAND ----------

SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## ROW_NUMBER()

-- COMMAND ----------

-- Assign a row number based on repair cost
SELECT
    base.job_id,
    base.customer_name,
    base.actual_cost,
    ROW_NUMBER() OVER (
        ORDER BY base.actual_cost DESC
    ) AS Row_Number
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## RANK() and DENSE_RANK()

-- COMMAND ----------

-- Rank repairs by actual cost
SELECT
    base.job_id,
    base.customer_name,
    base.actual_cost,
    RANK() OVER (
        ORDER BY base.actual_cost DESC
    ) AS Repair_Rank,
    DENSE_RANK() OVER (
        ORDER BY base.actual_cost DESC
    ) AS Dense_Repair_Rank
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## PARTITION BY

-- COMMAND ----------

-- Rank repairs within each brand
SELECT
    base.brand,
    base.job_id,
    base.actual_cost,
    ROW_NUMBER() OVER (
        PARTITION BY base.brand
        ORDER BY base.actual_cost DESC
    ) AS Brand_Rank
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## LAG() and LEAD()

-- COMMAND ----------

-- Previous repair cost within each brand
SELECT
    base.brand,
    base.job_id,
    base.actual_cost,
    LAG(base.actual_cost) OVER (
        PARTITION BY base.brand
        ORDER BY base.actual_cost
    ) AS Previous_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- Next repair cost within each brand
SELECT
    base.brand,
    base.job_id,
    base.actual_cost,
    LEAD(base.actual_cost) OVER (
        PARTITION BY base.brand
        ORDER BY base.actual_cost
    ) AS Next_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## NTILE()

-- COMMAND ----------

-- Divide repairs into four cost groups
SELECT
    base.job_id,
    base.actual_cost,
    NTILE(4) OVER (
        ORDER BY base.actual_cost
    ) AS Cost_Quartile
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Window Aggregates

-- COMMAND ----------

-- Running total of repair cost by brand
SELECT
    base.brand,
    base.job_id,
    base.actual_cost,
    SUM(base.actual_cost) OVER (
        PARTITION BY base.brand
        ORDER BY base.actual_cost
    ) AS Running_Total
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- Average repair cost by brand
SELECT
    base.brand,
    base.job_id,
    base.actual_cost,
    AVG(base.actual_cost) OVER (
        PARTITION BY base.brand
    ) AS Brand_Average_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC # Summary
-- MAGIC This notebook contains queries to:
-- MAGIC - Use ROW_NUMBER() to assign sequential row numbers.
-- MAGIC - Compare RANK() and DENSE_RANK() for ranking data.
-- MAGIC - Use PARTITION BY to calculate window functions within groups.
-- MAGIC - Use LAG() and LEAD() to access previous and next row values.
-- MAGIC - Divide data into groups using NTILE().
-- MAGIC - Calculate running totals and averages using window aggregate functions.

-- COMMAND ----------

