
-- ROW COUNT

SELECT
  COUNT(*) AS row_cnt,
  COUNT(DISTINCT customer_id) AS distinct_customers
FROM shop;

-- NULLS CHECH

SELECT
  SUM(customer_id IS NULL) AS null_customer_id,
  SUM(age IS NULL) AS null_age,
  SUM(gender IS NULL OR TRIM(gender) = '') AS bad_gender,
  SUM(item_purchased IS NULL OR TRIM(item_purchased) = '') AS bad_item,
  SUM(category IS NULL OR TRIM(category) = '') AS bad_category,
  SUM(purchase_amount_usd IS NULL) AS null_purchase_amount,
  SUM(location IS NULL OR TRIM(location) = '') AS bad_location,
  SUM(size IS NULL OR TRIM(size) = '') AS bad_size,
  SUM(color IS NULL OR TRIM(color) = '') AS bad_color,
  SUM(season IS NULL OR TRIM(season) = '') AS bad_season,
  SUM(review_rating IS NULL) AS null_review_rating,
  SUM(subscription_status IS NULL OR TRIM(subscription_status) = '') AS bad_subscription_status,
  SUM(payment_method IS NULL OR TRIM(payment_method) = '') AS bad_payment_method,
  SUM(shipping_type IS NULL OR TRIM(shipping_type) = '') AS bad_shipping_type,
  SUM(discount_applied_f IS NULL) AS null_discount_flag,
  SUM(promo_code_used_f IS NULL) AS null_promo_flag,
  SUM(previous_purchases IS NULL) AS null_previous_purchases,
  SUM(preferred_payment_method IS NULL OR TRIM(preferred_payment_method) = '') AS bad_preferred_payment,
  SUM(frequency_of_purchases IS NULL OR TRIM(frequency_of_purchases) = '') AS bad_frequency
FROM shop;

-- DOMAIN CHECH

SELECT
  SUM(discount_applied_f NOT IN (0,1)) AS bad_discount_values,
  SUM(promo_code_used_f NOT IN (0,1)) AS bad_promo_values
FROM shop;

-- VALUES CHECK

-- gender
SELECT TRIM(gender) AS gender, COUNT(*) cnt
FROM shop
GROUP BY TRIM(gender)
ORDER BY cnt DESC;

-- subscription_status
SELECT TRIM(subscription_status) AS subscription_status, COUNT(*) cnt
FROM shop
GROUP BY TRIM(subscription_status)
ORDER BY cnt DESC;

-- season
SELECT TRIM(season) AS season, COUNT(*) cnt
FROM shop
GROUP BY TRIM(season)
ORDER BY cnt DESC;

-- frequency_of_purchases
SELECT TRIM(frequency_of_purchases) AS frequency_of_purchases, COUNT(*) cnt
FROM shop
GROUP BY TRIM(frequency_of_purchases)
ORDER BY cnt DESC;

-- RANGE

SELECT
  SUM(age < 0 OR age > 110) AS bad_age,
  SUM(purchase_amount_usd <= 0) AS non_positive_purchase_amount,
  SUM(review_rating < 0 OR review_rating > 5) AS bad_review_rating,
  SUM(previous_purchases < 0) AS bad_previous_purchases
FROM shop;

-- CROOS FIELD RULES

SELECT COUNT(*) AS promo_without_discount_cnt
FROM shop
WHERE promo_code_used_f = 1 AND discount_applied_f = 0;

-- payment_method VS preferred_payment_method

SELECT
  TRIM(preferred_payment_method) AS preferred_payment_method,
  TRIM(payment_method) AS payment_method,
  COUNT(*) AS cnt
FROM shop
GROUP BY TRIM(preferred_payment_method), TRIM(payment_method)
ORDER BY cnt DESC;

-- DUPLICATES

SELECT customer_id, COUNT(*) AS cnt
FROM shop
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY cnt DESC;

