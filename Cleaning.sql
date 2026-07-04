/* Check Null Values */
SELECT COUNT(*) AS null_profits
FROM amazon
WHERE profit IS NULL
   OR sales IS NULL
   OR order_date IS NULL;

/* Check Duplicate Rows*/
SELECT order_id, product_id, sales, COUNT(*) AS cnt
FROM amazon
GROUP BY order_id, product_id, sales
HAVING cnt > 1;

-- Identify the split orders for documentation
SELECT order_id, product_id, customer_name,
       COUNT(*) AS line_items,
       SUM(quantity) AS total_qty,
       ROUND(SUM(sales),2) AS total_sales
FROM amazon
GROUP BY order_id, product_id, customer_name
HAVING COUNT(*) > 1
ORDER BY order_id;

-- Fix in MySQL after import
UPDATE amazon
SET postal_code = LPAD(postal_code, 5, '0')
WHERE LENGTH(postal_code) < 5;

-- Verify the fix
SELECT postal_code, city, state
FROM amazon
WHERE state IN ('Connecticut','New Jersey','Massachusetts')
LIMIT 10;

-- Use STR_TO_DATE during LOAD DATA (already in your import query)
SET order_date = STR_TO_DATE(@od, '%m/%d/%Y'),
    ship_date  = STR_TO_DATE(@sd, '%m/%d/%Y');

-- Verify dates parsed correctly
SELECT order_date, ship_date,
       DATEDIFF(ship_date, order_date) AS ship_days
FROM amazon
LIMIT 5;

-- Now you can do time analysis like this:
SELECT YEAR(order_date) AS yr,
       MONTH(order_date) AS mo,
       ROUND(SUM(sales),2) AS revenue
FROM amazon
GROUP BY yr, mo
ORDER BY yr, mo;

-- Document outliers with context
SELECT product_name, region,
       ROUND(sales,2) AS sales,
       ROUND(profit,2) AS profit,
       discount,
       ROUND(profit/sales*100,2) AS margin_pct
FROM amazon
WHERE sales > 10000
ORDER BY sales DESC;

-- Always verify this after any import
SELECT 'Category' AS col, category AS val, COUNT(*) AS cnt FROM amazon GROUP BY category
UNION ALL
SELECT 'Region', region, COUNT(*) FROM amazon GROUP BY region
UNION ALL
SELECT 'Segment', segment, COUNT(*) FROM amazon GROUP BY segment
UNION ALL
SELECT 'Ship Mode', ship_mode, COUNT(*) FROM amazon GROUP BY ship_mode
ORDER BY col, cnt DESC;