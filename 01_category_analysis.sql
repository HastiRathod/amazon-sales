-- File: 01_category_analysis.sql
-- Finding: Technology leads revenue but Furniture margin is only 2.49%

SELECT category,
  ROUND(SUM(sales), 2)  AS total_sales,
  ROUND(SUM(profit), 2) AS total_profit,
  ROUND(SUM(profit)/SUM(sales)*100, 2) AS margin_pct
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

Category	Total sales	Total profit	Margin %
Technology	$836,154	$145,455	17.40%
Furniture	$741,999	$18,451	2.49%
Office Supplies	$719,047	$122,491	17.04%

Furniture has 2nd highest revenue but barely 2.49% margin — nearly all profit is wiped out by heavy discounting on Tables and Bookcases.