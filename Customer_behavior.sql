-- Q1. Total revenue by Male vs Female
SELECT "Gender", SUM("Purchase Amount (USD)") AS revenue
FROM customer
GROUP BY "Gender";

-- Q2. Customers who used a discount and spent >= average purchase amount
SELECT "Customer ID", "Purchase Amount (USD)"
FROM customer
WHERE "Discount Applied" = 'Yes'
  AND "Purchase Amount (USD)" >= (SELECT AVG("Purchase Amount (USD)") FROM customer);

-- Q3. Top 5 products by highest average review rating
SELECT "Item Purchased",
       ROUND(AVG(("Review Rating")::numeric), 2) AS "Average Product Rating"
FROM customer
GROUP BY "Item Purchased"
ORDER BY AVG(("Review Rating")::numeric) DESC
LIMIT 5;

-- Q4. Avg Purchase Amount: Standard vs Express shipping
SELECT "Shipping Type",
       ROUND(AVG(("Purchase Amount (USD)")::numeric), 2) AS avg_purchase_amount
FROM customer
WHERE "Shipping Type" IN ('Standard','Express')
GROUP BY "Shipping Type";

-- Q5. Do subscribed customers spend more? (avg + total)
SELECT "Subscription Status" AS subscription_status,
       COUNT("Customer ID")   AS total_customers,
       ROUND(AVG(("Purchase Amount (USD)")::numeric), 2) AS avg_spend,
       ROUND(SUM(("Purchase Amount (USD)")::numeric), 2) AS total_revenue
FROM customer
GROUP BY "Subscription Status"
ORDER BY total_revenue DESC, avg_spend DESC;

-- Q6. Top 5 products with highest % of discounted purchases
SELECT "Item Purchased",
       ROUND(100.0 * SUM(CASE WHEN "Discount Applied" = 'Yes' THEN 1 ELSE 0 END)::numeric
                   / COUNT(*)::numeric, 2) AS discount_rate
FROM customer
GROUP BY "Item Purchased"
ORDER BY discount_rate DESC
LIMIT 5;

-- Q7. Segment customers by previous purchases: New / Returning / Loyal
WITH customer_type AS (
  SELECT "Customer ID",
         ("Previous Purchases")::int AS previous_purchases,
         CASE
           WHEN ("Previous Purchases")::int = 1 THEN 'New'
           WHEN ("Previous Purchases")::int BETWEEN 2 AND 10 THEN 'Returning'
           ELSE 'Loyal'
         END AS customer_segment
  FROM customer
)
SELECT customer_segment,
       COUNT(*) AS "Number of Customers"
FROM customer_type
GROUP BY customer_segment
ORDER BY "Number of Customers" DESC;

-- Q8. Top 3 most purchased products within each category
WITH item_counts AS (
  SELECT "Category",
         "Item Purchased",
         COUNT("Customer ID") AS total_orders,
         ROW_NUMBER() OVER (
           PARTITION BY "Category"
           ORDER BY COUNT("Customer ID") DESC
         ) AS item_rank
  FROM customer
  GROUP BY "Category", "Item Purchased"
)
SELECT item_rank, "Category", "Item Purchased", total_orders
FROM item_counts
WHERE item_rank <= 3
ORDER BY "Category", item_rank;

-- Q9. Are repeat buyers (>5 previous purchases) likely to subscribe?
SELECT "Subscription Status",
       COUNT("Customer ID") AS repeat_buyers
FROM customer
WHERE ("Previous Purchases")::int > 5
GROUP BY "Subscription Status";

-- Q10. Revenue contribution by age group
SELECT "Age Group",
       SUM(("Purchase Amount (USD)")::numeric) AS total_revenue
FROM customer
GROUP BY "Age Group"
ORDER BY total_revenue DESC;