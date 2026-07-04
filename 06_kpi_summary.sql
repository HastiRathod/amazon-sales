-- File: 06_kpi_summary.sql
-- Run this single query to get all KPIs at once

SELECT
  ROUND(SUM(sales), 2)                            AS total_revenue,
  ROUND(SUM(profit), 2)                           AS total_profit,
  ROUND(SUM(profit)/SUM(sales)*100, 2)            AS profit_margin_pct,
  COUNT(DISTINCT order_id)                        AS total_orders,
  ROUND(SUM(sales)/COUNT(DISTINCT order_id), 2)   AS avg_order_value,
  COUNT(DISTINCT customer_id)                     AS total_customers
FROM superstore;