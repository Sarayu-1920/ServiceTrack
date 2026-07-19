-- Databricks notebook source
-- MAGIC %md
-- MAGIC # SQL 06 - Business Insights

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Business Insight 1 - Top Performing Technicians

-- COMMAND ----------

WITH TechnicianSummary AS (
    SELECT
        technician_id,
        technician_name,
        COUNT(*) AS Jobs_Completed,
        AVG(actual_cost) AS Average_Repair_Cost
    FROM servicetrack_catalog.servicetrack.gold_base_model
    WHERE job_status = 'Completed'
      AND technician_id IS NOT NULL
      AND actual_cost IS NOT NULL
    GROUP BY technician_id, technician_name
)

SELECT
    technician_name,
    Jobs_Completed,
    ROUND(Average_Repair_Cost, 2) AS Average_Repair_Cost
FROM TechnicianSummary
ORDER BY Jobs_Completed DESC,
         Average_Repair_Cost DESC
LIMIT 5;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC This query identifies the technicians who completed the highest number of repair jobs. If multiple technicians have the same number of completed jobs, the average repair cost is used as a secondary ranking criterion.

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Business Insight 2 - Brands with the Highest Average Repair Cost

-- COMMAND ----------

WITH BrandCostSummary AS (
    SELECT
        brand,
        COUNT(*) AS Total_Repairs,
        AVG(actual_cost) AS Average_Repair_Cost
    FROM servicetrack_catalog.servicetrack.gold_base_model
    WHERE actual_cost IS NOT NULL
    GROUP BY brand
)

SELECT
    brand,
    Total_Repairs,
    ROUND(Average_Repair_Cost, 2) AS Average_Repair_Cost
FROM BrandCostSummary
ORDER BY Average_Repair_Cost DESC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC This query identifies the brands with the highest average repair cost. It helps estimate service expenses and identify brands that are typically more expensive to repair.

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Business Insight 3 - Customers Spending Above the Overall Average

-- COMMAND ----------

WITH OverallAverage AS (
    SELECT AVG(actual_cost) AS Avg_Cost
    FROM servicetrack_catalog.servicetrack.gold_base_model
    WHERE actual_cost IS NOT NULL
)

SELECT
    base.customer_name,
    base.job_id,
    base.actual_cost
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
CROSS JOIN OverallAverage
WHERE base.actual_cost > OverallAverage.Avg_Cost
ORDER BY base.actual_cost DESC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC This query identifies customers whose repair cost is higher than the overall average repair cost.

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Business Insight 4 - Technician Ranking by Average Repair Cost

-- COMMAND ----------

SELECT
    base.technician_name,
    COUNT(*) AS Jobs_Completed,
    ROUND(AVG(base.actual_cost),2) AS Average_Repair_Cost,
    RANK() OVER (
        ORDER BY AVG(base.actual_cost) DESC
    ) AS Technician_Rank
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
WHERE base.actual_cost IS NOT NULL
  AND base.technician_name IS NOT NULL
GROUP BY base.technician_name;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC This query ranks technicians based on their average repair cost.

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Business Insight 5 - Repairs Costing Above Brand Average

-- COMMAND ----------

WITH BrandAverage AS (
    SELECT
        brand,
        AVG(actual_cost) AS Average_Cost
    FROM servicetrack_catalog.servicetrack.gold_base_model
    WHERE actual_cost IS NOT NULL
    GROUP BY brand
)

SELECT
    base.job_id,
    base.customer_name,
    base.brand,
    base.actual_cost,
    ROUND(avg_brand.Average_Cost,2) AS Brand_Average
FROM servicetrack_catalog.servicetrack.gold_base_model AS base
INNER JOIN BrandAverage AS avg_brand
    ON base.brand = avg_brand.brand
WHERE base.actual_cost > avg_brand.Average_Cost
ORDER BY base.brand, base.actual_cost DESC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC This query finds repair jobs that cost more than the average repair cost for their respective brand.

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Business Insight 6 - Customer Spending Categories

-- COMMAND ----------

SELECT
    customer_name,
    ROUND(SUM(actual_cost),2) AS Total_Spent,
    CASE
        WHEN SUM(actual_cost) >= 20000 THEN 'High Value'
        WHEN SUM(actual_cost) >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Customer_Category
FROM servicetrack_catalog.servicetrack.gold_base_model
WHERE actual_cost IS NOT NULL
GROUP BY customer_name
ORDER BY Total_Spent DESC;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC This query classifies customers based on their total repair spending.

-- COMMAND ----------

-- MAGIC %md
-- MAGIC # Summary
-- MAGIC This notebook contains queries to:
-- MAGIC - Identify top-performing technicians.
-- MAGIC - Analyze brands with the highest repair costs.
-- MAGIC - Find repairs costing above the overall average.
-- MAGIC - Rank technicians using window functions.
-- MAGIC - Compare repairs against brand averages.
-- MAGIC - Segment customers based on total spending.
-- MAGIC

-- COMMAND ----------

