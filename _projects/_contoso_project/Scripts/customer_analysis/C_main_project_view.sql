CREATE OR REPLACE VIEW cohort_analysis AS
--EXPLAIN ANALYZE
WITH customer_revenue AS (
	SELECT
		sales.customerkey,
		sales.orderdate,
		COUNT(orderkey) AS num_orders,
		SUM(quantity * netprice / exchangerate) AS total_revenue,
		MIN(sales.orderdate) OVER(PARTITION BY sales.customerkey) AS first_purchase_date,
		MAX(sales.orderdate) OVER(PARTITION BY sales.customerkey) AS last_purchase_date, -- Added for customer retention analysis
		MAX(sales.orderdate) OVER() AS last_order_date, -- Added for customer retention analysis
		EXTRACT(YEAR FROM MIN(sales.orderdate) OVER(PARTITION BY sales.customerkey)) AS cohort_year,
		customer.givenname,
		customer.surname,
		customer.countryfull,
		customer.age
	FROM sales
	LEFT JOIN customer ON customer.customerkey = sales.customerkey
	GROUP BY
		sales.customerkey,
		sales.orderdate,
		customer.givenname,
		customer.surname,
		customer.countryfull,
		customer.age
)
/* Addendum to primary view code */
SELECT *,
	CONCAT(TRIM(givenname), ' ', UPPER(TRIM(surname))) AS fullname
FROM customer_revenue;

--DROP VIEW cohort_analysis;