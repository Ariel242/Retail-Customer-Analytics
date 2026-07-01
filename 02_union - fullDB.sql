CREATE OR REPLACE VIEW vw_shopping AS
SELECT
  t2.`Customer ID` AS customer_id,
  t2.`Age` AS age,
  t2.`Gender` AS gender,
  t2.`Item Purchased` AS item_purchased,
  t2.`Category` AS category,
  t2.`Purchase Amount (USD)` AS purchase_amount_usd,
  t2.`Location` AS location,
  t2.`Size` AS size,
  t2.`Color` AS color,
  t2.`Season` AS season,

  t1.`Review Rating` AS review_rating,
  t1.`Subscription Status` AS subscription_status,
  t1.`Payment Method` AS payment_method,
  t1.`Shipping Type` AS shipping_type,
  CASE WHEN t1.`Discount Applied` = 'Yes' THEN 1 ELSE 0 END AS discount_applied_f,
  CASE WHEN t1.`Promo Code Used` = 'Yes' THEN 1 ELSE 0 END AS promo_code_used_f,
  t1.`Previous Purchases` AS previous_purchases,
  t1.`Preferred Payment Method` AS preferred_payment_method,
  t1.`Frequency of Purchases` AS frequency_of_purchases
FROM table2 t2
LEFT JOIN table1 t1
  ON t2.`Customer ID` = t1.`Customer ID`;

SELECT
  (SELECT COUNT(*) FROM table2) AS rows_table2,
  (SELECT COUNT(*) FROM vw_shopping) AS rows_view;

