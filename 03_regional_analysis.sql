-- File: 03_regional_analysis.sql
-- Finding: West leads profit at $108K; Central is lowest at $39.7K
-- Added margin_pct to show Central has worst profitability efficiency

SELECT region,
  ROUND(SUM(sales), 2)   AS total_sales,
  ROUND(SUM(profit), 2)  AS total_profit,
  COUNT(DISTINCT order_id) AS total_orders,
  ROUND(SUM(profit)/SUM(sales)*100, 2) AS margin_pct
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

Region	Sales	Profit	Orders	Margin
West	$725,457	$108,418 1,611	14.94%
East	$678,781	$91,522	1,401	13.48%
South	$391,721	$46,749	822	11.93%
Central	$501,239	$39,706	1,175	7.92%

Central has $501K revenue but only 7.92% margin — nearly half of West's 14.94%. Central's discount practices are the likely cause. Investigate Central sub-category mix.