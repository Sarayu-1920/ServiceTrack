-- Databricks notebook source
-- MAGIC %md
-- MAGIC # SQL 01 - SELECT, WHERE, ORDER BY

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## View Gold Table

-- COMMAND ----------

DESCRIBE servicetrack_catalog.servicetrack.gold_base_model;

-- COMMAND ----------

-- Select all columns
SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Select required columns
SELECT
    base.job_id,
    base.customer_name,
    base.brand,
    base.issue_type,
    base.technician_name
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Rename columns using aliases
SELECT
    base.job_id AS Job_ID,
    base.customer_name AS Customer_Name,
    base.brand AS Brand,
    base.device_type AS Device_Type,
    base.actual_cost AS Repair_Cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Calculate cost difference for completed jobs
SELECT
    base.job_id,
    base.estimated_cost,
    base.actual_cost,
    base.actual_cost - base.estimated_cost AS Cost_Difference
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.estimated_cost IS NOT NULL
  AND base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- Select distinct customer cities
SELECT DISTINCT
    base.city
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Select distinct brands and device types
SELECT DISTINCT
    base.brand,
    base.device_type
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## DISTINCT

-- COMMAND ----------

-- Display unique brands
SELECT DISTINCT
    base.brand
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Display unique device types
SELECT DISTINCT
    base.device_type
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Display unique issue types
SELECT DISTINCT
    base.issue_type
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Display unique job statuses
SELECT DISTINCT
    base.job_status
FROM servicetrack_catalog.servicetrack.gold_base_model AS base;

-- COMMAND ----------

-- Display unique cities
SELECT DISTINCT
    base.city
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
ORDER BY base.city;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## WHERE

-- COMMAND ----------

-- Jobs for Apple devices
SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.brand = 'Apple';

-- COMMAND ----------

-- Completed jobs
SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.job_status = 'Completed';

-- COMMAND ----------

-- High-value repairs
SELECT
    base.job_id,
    base.customer_name,
    base.brand,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost > 8000;

-- COMMAND ----------

-- Jobs received after January 1, 2023
SELECT
    base.job_id,
    base.customer_name,
    base.received_date
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.received_date >= '2023-01-01';

-- COMMAND ----------

-- Devices under warranty
SELECT
    base.job_id,
    base.brand,
    base.device_type,
    base.warranty_months
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.warranty_months > 0;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## AND, OR, NOT

-- COMMAND ----------

-- AND: Completed Apple repairs
SELECT
    base.job_id,
    base.customer_name,
    base.brand,
    base.job_status
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.brand = 'Apple'
  AND base.job_status = 'Completed';

-- COMMAND ----------

-- OR: Apple or Samsung devices
SELECT
    base.job_id,
    base.customer_name,
    base.brand
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.brand = 'Apple'
   OR base.brand = 'Samsung';

-- COMMAND ----------

-- NOT: Jobs that are not completed
SELECT
    base.job_id,
    base.customer_name,
    base.job_status
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE NOT base.job_status = 'Completed';

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## IN

-- COMMAND ----------

-- Jobs for selected brands
SELECT
    base.job_id,
    base.customer_name,
    base.brand
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.brand IN ('Apple', 'Samsung', 'OnePlus');

-- COMMAND ----------

-- Jobs for selected brands
SELECT
    base.job_id,
    base.customer_name,
    base.brand
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.brand IN ('Apple', 'Samsung', 'OnePlus');

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## BETWEEN

-- COMMAND ----------

-- Repairs with actual cost between 2000 and 10000
SELECT
    base.job_id,
    base.customer_name,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost BETWEEN 2000 AND 10000;

-- COMMAND ----------

-- Jobs received during 2025
SELECT
    base.job_id,
    base.customer_name,
    base.received_date
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.received_date BETWEEN '2024-01-01' AND '2024-12-31';

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## LIKE

-- COMMAND ----------

-- Customer names starting with 'A'
SELECT
    base.customer_name,
    base.city
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.customer_name LIKE 'A%';

-- COMMAND ----------

-- Device models with MIC series
SELECT DISTINCT
    base.brand,
    base.model_series
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.model_series LIKE '%MIC%';

-- COMMAND ----------

-- Technician names ending with 'Kumar'
SELECT DISTINCT
    base.technician_name
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.technician_name LIKE '%Reddy';

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## IS NULL / IS NOT NULL

-- COMMAND ----------

-- Jobs with no actual cost recorded
SELECT
    base.job_id,
    base.job_status,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NULL;

-- COMMAND ----------

-- Jobs with actual cost available
SELECT
    base.job_id,
    base.job_status,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## ORDER BY

-- COMMAND ----------

-- Sort repairs by actual cost (highest first)
SELECT
    base.job_id,
    base.customer_name,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
ORDER BY base.actual_cost DESC;

-- COMMAND ----------

-- Sort customers alphabetically
SELECT
    base.customer_name,
    base.city
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
ORDER BY base.customer_name ASC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## LIMIT

-- COMMAND ----------

-- Top 5 most expensive repairs
SELECT
    base.job_id,
    base.customer_name,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
ORDER BY base.actual_cost DESC
LIMIT 5;

-- COMMAND ----------

-- First 10 records
SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
LIMIT 10;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC #Summary
-- MAGIC This notebook contains sql queries to:
-- MAGIC - Retrieve data using SELECT.
-- MAGIC - Filter records using WHERE.
-- MAGIC - Use DISTINCT to remove duplicates.
-- MAGIC - Apply AND, OR, NOT, IN, BETWEEN, and LIKE.
-- MAGIC - Handle NULL values.
-- MAGIC - Sort results using ORDER BY.
-- MAGIC - Limit output using LIMIT.

-- COMMAND ----------

