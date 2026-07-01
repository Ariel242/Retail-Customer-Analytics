
-- Revenue Share per Category

SELECT
  category,
  COUNT(*) AS customers,
  ROUND(SUM(purchase_amount_usd), 2) AS revenue,
  ROUND(AVG(purchase_amount_usd), 2) AS avg_spend_per_customer,
  ROUND(100 * SUM(purchase_amount_usd) / (SELECT SUM(purchase_amount_usd) FROM shop), 2) AS pct_revenue
FROM shop
GROUP BY category
ORDER BY revenue DESC;

-- Precentile

-- להוסיף אחוזונים


-- Average Spent per User in a Category

SELECT
	category,
	ROUND(AVG(purchase_amount_usd), 2) avg_per_user
FROM shop
GROUP BY category
ORDER BY avg_per_user DESC;

-- Revenue Share per Age Segment

WITH D AS (SELECT
			CASE
				WHEN age BETWEEN 18 AND 24 THEN '18-24'
				WHEN age BETWEEN 25 AND 34 THEN '25-34'
				WHEN age BETWEEN 35 AND 44 THEN '35-44'
				WHEN age BETWEEN 45 AND 54 THEN '45-54'
                WHEN age BETWEEN 55 AND 64 THEN '55-64'
				ELSE '65 +'
			END AS age_group,
            purchase_amount_usd
		FROM shop)
SELECT
	age_group,
    COUNT(*) AS customers,
    SUM(purchase_amount_usd) AS revenue,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_spend_per_customer,
	ROUND(100 * SUM(purchase_amount_usd) / (SELECT SUM(purchase_amount_usd) FROM shop), 2) AS pct_revenue
FROM D
GROUP BY age_group
ORDER BY age_group;

-- Average Spent per User in a Age GROUP

WITH D AS (SELECT
			CASE
				WHEN age BETWEEN 18 AND 24 THEN '18-24'
				WHEN age BETWEEN 25 AND 34 THEN '25-34'
				WHEN age BETWEEN 35 AND 44 THEN '35-44'
				WHEN age BETWEEN 45 AND 54 THEN '45-54'
                WHEN age BETWEEN 55 AND 64 THEN '55-64'
				ELSE '65 +'
			END AS age_group,
            purchase_amount_usd
		FROM shop)
SELECT
	age_group,
	ROUND(AVG(purchase_amount_usd), 2) AS avg_per_user_age_group
FROM D
GROUP BY age_group;

-- Revenue Share per Gender

SELECT
	LOWER(gender) AS gender,
    COUNT(*) AS customers,
    SUM(purchase_amount_usd) AS revenue,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_spend_per_customer,
    ROUND(100 * SUM(purchase_amount_usd) / (SELECT SUM(purchase_amount_usd) FROM shop), 2) AS pct_revenue
FROM shop
GROUP BY gender;

-- Average Spent per User in Gender

SELECT
	gender,
	ROUND(AVG(purchase_amount_usd), 2) AS avg_per_user_gender
FROM shop
GROUP BY gender;

-- Revenue Share per Location

SELECT
	location,
	ROUND(100 * SUM(purchase_amount_usd) / SUM(SUM(purchase_amount_usd)) OVER(), 2) AS pct_revenue
FROM shop
GROUP BY location
ORDER BY pct_revenue DESC;

-- Average Spent per User in Location

SELECT
	location,
	ROUND(AVG(purchase_amount_usd), 2) AS avg_per_user_location
FROM shop
GROUP BY location
ORDER BY avg_per_user_location DESC;

WITH loca AS (
  SELECT
    location,
    SUM(purchase_amount_usd) AS revenue,
    COUNT(DISTINCT customer_id) AS customers
  FROM shop
  GROUP BY location
),
ranked AS (
  SELECT
    location,
    revenue,
    customers,
    DENSE_RANK() OVER (ORDER BY revenue DESC) AS rnk
  FROM loca
),
grouped AS (
  SELECT
    CASE WHEN rnk <= 10 THEN location ELSE 'Other' END AS location_group,
    SUM(revenue)   AS revenue,
    SUM(customers) AS customers
  FROM ranked
  GROUP BY 1
)
SELECT
  location_group,
  ROUND(revenue, 2) AS revenue,
  ROUND(100 * revenue / (SELECT SUM(purchase_amount_usd) FROM shop), 2) AS pct_revenue,
  customers,
  ROUND(revenue / NULLIF(customers, 0), 2) AS avg_per_user_location
FROM grouped
ORDER BY revenue DESC;

-- Repeat Purchase Rate

SELECT
	ROUND(100 * (SUM(CASE WHEN previous_purchases > 1 THEN 1 ELSE 0 END) / COUNT(*)), 2) AS repeat_customer_pct
FROM shop;

-- Subscriptions Contribution pct

SELECT 
	ROUND(((SELECT SUM(purchase_amount_usd) FROM shop WHERE LOWER(subscription_status) = 'yes') /	
	SUM(purchase_amount_usd) * 100), 2) AS Subscriptions_Contribution_pct
FROM shop;

SELECT
	ROUND(100 * AVG(CASE WHEN LOWER(subscription_status) = 'yes' THEN 1 ELSE 0 END), 2) AS subscription_penetration_pct,
	ROUND(AVG(CASE WHEN LOWER(subscription_status) = 'yes' THEN purchase_amount_usd END), 2) AS avg_spend_subscribers,
    ROUND(AVG(CASE WHEN LOWER(subscription_status) != 'yes' THEN purchase_amount_usd END), 2) AS avg_spend_not_subscribers,
    ROUND(AVG(CASE WHEN LOWER(subscription_status) = 'yes' THEN purchase_amount_usd END) /
		AVG(CASE WHEN LOWER(subscription_status)!='yes' THEN purchase_amount_usd END), 2) AS spend_lift_sub
FROM shop;
    
-- Revenue: Category * Subscription

SELECT
  category,
  CASE WHEN LOWER(subscription_status)='yes' THEN 'subscribed' ELSE 'not_subscribed' END AS sub_group,
  COUNT(*) AS customers,
  ROUND(SUM(purchase_amount_usd), 2) AS revenue,
  ROUND(AVG(purchase_amount_usd), 2) AS avg_spend
FROM shop
GROUP BY category, sub_group
ORDER BY category, revenue DESC;

-- Revenue: Category * age group

WITH d AS (
  SELECT
    CASE
      WHEN age BETWEEN 18 AND 24 THEN '18-24'
      WHEN age BETWEEN 25 AND 34 THEN '25-34'
      WHEN age BETWEEN 35 AND 44 THEN '35-44'
      WHEN age BETWEEN 45 AND 54 THEN '45-54'
      WHEN age BETWEEN 55 AND 64 THEN '55-64'
      ELSE '65+'
    END AS age_group,
    category,
    purchase_amount_usd
  FROM shop
)
SELECT
  age_group,
  category,
  COUNT(*) AS customers,
  ROUND(SUM(purchase_amount_usd), 2) AS revenue,
  ROUND(100 * SUM(purchase_amount_usd) / SUM(SUM(purchase_amount_usd)) OVER (PARTITION BY age_group), 2) AS pct_within_age_group
FROM d
GROUP BY age_group, category
ORDER BY age_group, revenue DESC;

-- Previous purchases

SELECT
	CASE
		WHEN  previous_purchases = 0 THEN '0'
		WHEN previous_purchases BETWEEN 1 AND 4 THEN '1-4'
		WHEN previous_purchases BETWEEN 5 AND 10 THEN '5-10'
		ELSE '10+'
	END AS previous_purch,
	COUNT(*) AS customers,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_spend,
    ROUND(SUM(purchase_amount_usd), 2) AS revenue,
    ROUND(100 * SUM(purchase_amount_usd) / (SELECT SUM(purchase_amount_usd) FROM shop), 2) AS pct_revenue
FROM shop
GROUP BY previous_purch
ORDER BY customers DESC;

-- 

SELECT * FROM shop LIMIT 10;


