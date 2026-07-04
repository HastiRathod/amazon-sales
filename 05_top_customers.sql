-- File: 05_top_customers.sql
-- Finding: Top revenue customer (Sean Miller) is actually unprofitable
-- Always include profit alongside sales — revenue alone is misleading

SELECT customer_name,
  ROUND(SUM(sales), 2)  AS total_spent,
  ROUND(SUM(profit), 2) AS total_profit,
  COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

Customer	Sales	Profit	Orders
Sean Miller	$25,043	–$1,981	5
Tamara Chand	$19,052	+$8,981	5
Raymond Buch	$15,117	+$6,976	6
Tom Ashbrook	$14,595	+$4,704	4
Adrian Barton	$14,473	+$5,445	10

Sean Miller is the #1 revenue customer but generates –$1,981 in profit. He is being over-discounted. Tamara Chand at #2 generates $8,981 profit from less revenue — a far more valuable customer.