-- File: 04_discount_impact.sql
-- Finding: Every discount tier above 20% produces negative avg profit
-- CASE buckets are far more useful than raw discount values

SELECT
  CASE
    WHEN discount = 0     THEN '1 - No discount'
    WHEN discount <= 0.2  THEN '2 - Low (0-20%)'
    WHEN discount <= 0.4  THEN '3 - High (20-40%)'
    ELSE                       '4 - Very high (40%+)'
  END AS discount_tier,
  COUNT(*) AS orders,
  ROUND(AVG(profit), 2) AS avg_profit
FROM superstore
GROUP BY discount_tier
ORDER BY avg_profit DESC;

Discount tier	Orders	Avg profit
1 - No discount	4,798	+$66.90
2 - Low (0–20%)	3,803	+$26.50
3 - High (20–40%)	460	–$77.86
4 - Very high (40%+)	933	–$106.71

Your headline finding. 1,393 orders (14% of all orders) are at 20%+ discount and losing money on average. Capping discounts at 20% is the single highest-impact recommendation.