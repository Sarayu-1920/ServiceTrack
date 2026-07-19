-- Databricks notebook source
-- MAGIC %md
-- MAGIC # SQL 02 - Aggregate Functions, GROUP BY, HAVING

-- COMMAND ----------

SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Aggregate Functions

-- COMMAND ----------

-- Total number of repair jobs
SELECT
    COUNT(*) AS Total_Jobs
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Total repair cost
SELECT
    SUM(base.actual_cost) AS Total_Repair_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Average repair cost
SELECT
    AVG(base.actual_cost) AS Average_Repair_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Minimum and maximum repair cost
SELECT
    MIN(base.actual_cost) AS Minimum_Cost,
    MAX(base.actual_cost) AS Maximum_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## GROUP BY

-- COMMAND ----------

-- MAGIC %md
-- MAGIC GROUP BY combines rows that have the same values into a single group. Aggregate functions such as COUNT(), SUM(), and AVG() are then calculated for each group.

-- COMMAND ----------

-- Total repair jobs by brand
SELECT
    base.brand,
    COUNT(*) AS Total_Jobs
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
GROUP BY base.brand
ORDER BY Total_Jobs DESC;

-- COMMAND ----------

-- Average repair cost by job status
SELECT
    base.job_status,
    AVG(base.actual_cost) AS Average_Repair_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
GROUP BY base.job_status
ORDER BY Average_Repair_Cost DESC;

-- COMMAND ----------

-- Jobs handled by each technician
SELECT
    base.technician_name,
    COUNT(*) AS Total_Jobs
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
GROUP BY base.technician_name
ORDER BY Total_Jobs DESC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## HAVING

-- COMMAND ----------

-- Brands with more than 10 repair jobs
SELECT
    base.brand,
    COUNT(*) AS Total_Jobs
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
GROUP BY base.brand
HAVING COUNT(*) > 10
ORDER BY Total_Jobs DESC;

-- COMMAND ----------

-- Technicians with an average repair cost above 5000
SELECT
    base.technician_name,
    AVG(base.actual_cost) AS Average_Repair_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
GROUP BY base.technician_name
HAVING AVG(base.actual_cost) > 5000
ORDER BY Average_Repair_Cost DESC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC # Summary
-- MAGIC
-- MAGIC - Use aggregate functions such as COUNT(), SUM(), AVG(), MIN(), and MAX().
-- MAGIC - Group data using GROUP BY.
-- MAGIC - Filter grouped results using HAVING.

-- COMMAND ----------

