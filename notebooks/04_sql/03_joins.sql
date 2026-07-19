-- Databricks notebook source
-- MAGIC %md
-- MAGIC # SQL 03 - JOINS

-- COMMAND ----------

SELECT *
FROM servicetrack_catalog.servicetrack.gold_base_model;

-- COMMAND ----------

DESCRIBE servicetrack_catalog.servicetrack.gold_technician_performance;

-- COMMAND ----------

-- Technician performance gold table
SELECT *
FROM servicetrack_catalog.servicetrack.gold_technician_performance;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## INNER JOIN

-- COMMAND ----------

-- INNER JOIN: Match repair jobs with technician performance
SELECT
    base.job_id,
    base.customer_name,
    base.technician_name,
    tech.jobs_completed,
    tech.avg_repair_days
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
INNER JOIN servicetrack_catalog.servicetrack.gold_technician_performance AS tech
    ON base.technician_id = tech.technician_id
WHERE base.technician_name IS NOT NULL;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## LEFT, RIGHT, FULL OUTER JOIN

-- COMMAND ----------

-- LEFT JOIN: Show all repair jobs with technician performance when available
SELECT
    base.job_id,
    base.customer_name,
    base.technician_name,
    tech.jobs_completed,
    tech.avg_repair_days
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
LEFT JOIN servicetrack_catalog.servicetrack.gold_technician_performance AS tech
    ON base.technician_id = tech.technician_id;

-- COMMAND ----------

-- RIGHT JOIN: Show all technicians even if they have no matching repair jobs
SELECT
    base.job_id,
    base.customer_name,
    tech.technician_name,
    tech.jobs_completed,
    tech.avg_repair_days
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
RIGHT JOIN servicetrack_catalog.servicetrack.gold_technician_performance AS tech
    ON base.technician_id = tech.technician_id;

-- COMMAND ----------

-- FULL OUTER JOIN: Show all repair jobs and all technicians
SELECT
    base.job_id,
    base.customer_name,
    base.technician_name,
    tech.jobs_completed,
    tech.avg_repair_days
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
FULL OUTER JOIN servicetrack_catalog.servicetrack.gold_technician_performance AS tech
    ON base.technician_id = tech.technician_id;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC # Summary
-- MAGIC Operations performedd
-- MAGIC - Combine data from multiple tables using JOINs.
-- MAGIC - Use INNER JOIN to return matching records.
-- MAGIC - Use LEFT JOIN to return all rows from the left table.
-- MAGIC - Use RIGHT JOIN to return all rows from the right table.
-- MAGIC - Use FULL OUTER JOIN to return all rows from both tables.
-- MAGIC

-- COMMAND ----------

