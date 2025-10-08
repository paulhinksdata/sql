SELECT
	DATE_TRUNC('month',cohort_analysis.orderdate)::DATE AS purchase_month,
	COUNT(DISTINCT customerkey) AS total_customers,
	SUM(total_revenue) AS total_revenue,
	SUM(total_revenue)/COUNT(DISTINCT customerkey) AS revenue_per_customer
FROM 
	cohort_analysis
WHERE
	orderdate = first_purchase_date
GROUP BY
	purchase_month 
ORDER BY 
	purchase_month;
