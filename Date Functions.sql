-- Databricks notebook source
--Q1
SELECT order_id,
 customer_id,
  order_date,
  DAYNAME(order_date) AS day_name
FROM brightlearnsql.date.q_01_day_name_from_order_date;
--Q2
SELECT customer_id,
customer_name,
signup_date,
MONTHNAME(signup_date) AS signup_month_name
FROM brightlearnsql.date.q_02_month_name_from_signup_date; 
--Q3
SELECT sale_id,
product_name,
sale_date,
MONTH(sale_date) AS sale_month
FROM brightlearnsql.date.q_03_month_number_from_sale_date;
--Q4
SELECT transaction_id,
customer_id,
transaction_date,
YEAR(transaction_date)AS transaction_year
FROM brightlearnsql.date.q_04_year_from_transaction_date;
--Q5
SELECT delivery_id,
customer_id,
delivery_date,DAY(delivery_date) AS day_of_month
FROM brightlearnsql.date.q_05_day_of_month_from_delivery_date;
--Q6
SELECT employee_id,
employee_name,
department,CURRENT_DATE() AS today_date
FROM brightlearnsql.date.q_06_add_todays_date;
--Q7
SELECT order_id,
customer_id,
order_date_text,
TO_DATE(current_date(),'yyyyMMdd') as order_date
FROM brightlearnsql.date.q_07_convert_text_to_date;
--Q8
SELECT payment_id,
customer_id,
payment_date,
TO_CHAR(payment_date,'yyyyMMdd') AS formatted_payment_date
FROM brightlearnsql.date.q_08_format_date_as_text;
--Q9
SELECT customer_id,
customer_name,
last_purchase_date,
DATEDIFF(CURRENT_DATE(),last_purchase_date) AS days_since_last_purchase
FROM brightlearnsql.date.q_09_days_since_last_purchase;
--Q10
SELECT order_id,
customer_id,
order_date,
DATEADD(day,7,order_date) AS expected_delivery_date
FROM brightlearnsql.date.q_10_expected_delivery_date;
--Q11
SELECT booking_id,
customer_id,
YEAR(booking_date) AS booking_year,
MONTH(booking_date) AS booking_month,
DAY (booking_date) AS booking_day
FROM brightlearnsql.date.q_11_year_month_day_separately;
--Q12
SELECT order_id,
customer_id,amount,
order_date AS order_year
FROM brightlearnsql.date.q_12_filter_orders_from_2026
WHERE YEAR(order_date) = '2026';
--Q13
SELECT order_id,
customer_id,amount,
MONTH(order_date) AS order_month
FROM brightlearnsql.date.q_13_filter_orders_from_march
WHERE MONTH(order_date) = 3;
--Q14
SELECT subscription_id,
customer_id,
LAST_DAY(start_date) AS month_end_date
FROM brightlearnsql.date.q_14_last_day_of_the_month;
--Q15
SELECT send_id,
customer_id,
DATE_TRUNC('month',send_date) AS month_start_date
FROM brightlearnsql.date.q_15_first_day_of_the_month;
--Q16
SELECT invoice_id,
customer_id,
invoice_date,
DATE_FORMAT(invoice_date,'MMMM yyyy') AS invoice_month_year
FROM brightlearnsql.date.q_16_format_as_month_and_year;
--Q17
SELECT customer_id,
customer_name,
date_of_birth,
DATEDIFF(YEAR,date_of_birth,CURRENT_DATE())
FROM brightlearnsql.date.q_17_customer_age_from_date_of_birth;
--Q18
SELECT order_id,
customer_id,
order_date,
DAYNAME(order_date) AS day_name,
CASE 
    WHEN DAYOFWEEK(order_date) IN ('1','7') THEN 'Weekend'
    ELSE 'Weekday'
    END AS day_type
 FROM brightlearnsql.date.q_18_classify_weekend_vs_weekday;

 --Q19
 SELECT transaction_id,
 customer_id,
  transaction_date,
  QUARTER(transaction_date) AS transaction_quarter,amount
  FROM brightlearnsql.date.q_19_transactions_by_quarter;
--Q20
SELECT
    order_id,
    customer_id,
    order_date,
    DATEDIFF(CURRENT_DATE(), order_date) AS days_since_order,
    amount
FROM brightlearnsql.date.q_20_orders_older_than_30_days
WHERE DATEDIFF(CURRENT_DATE(), order_date) > 30;

--Bonus question
SELECT
    customer_id,
    customer_name,
    last_purchase_date,
    DATEDIFF(CURRENT_DATE(), last_purchase_date) AS days_since_last_purchase,
    CASE
        WHEN DATEDIFF(CURRENT_DATE(), last_purchase_date) <= 30 THEN 'Active Customer'
        WHEN DATEDIFF(CURRENT_DATE(), last_purchase_date) BETWEEN 31 AND 90 THEN 'At Risk Customer'
        ELSE 'Inactive Customer'
    END AS customer_status
FROM brightlearnsql.date.customer_recency_2;

