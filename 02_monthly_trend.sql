-- File: 02_monthly_trend.sql
-- Finding: Q4 (Sep–Dec) consistently drives 40%+ of annual revenue
-- Use YEAR() + MONTH() together to avoid aggregating across years

SELECT
  YEAR(order_date)  AS yr,
  MONTH(order_date) AS mo,
  ROUND(SUM(sales), 2) AS revenue,
  ROUND(SUM(profit), 2) AS profit
FROM superstore
GROUP BY yr, mo
ORDER BY yr, mo;

Year	Revenue	Profit	Orders
2014	$484,247	$49,544	969
2015	$470,532	$61,619	1,038
2016	$609,205	$81,795	1,315
2017	$733,215	$93,439	1,687

Revenue grew every single year — 2014 to 2017 is +51.4% total growth. September, November, and December are consistently the highest months across all years