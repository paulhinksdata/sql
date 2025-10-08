--EXPLAIN ANALYZE
WITH return_status AS (
    SELECT
        customerkey,
        fullname,
        last_purchase_date,
        CASE
            WHEN last_purchase_date < last_order_date - INTERVAL '6 months' THEN 'Churned'
            ELSE 'Active'
        END AS customer_status,
        cohort_year
    FROM
        cohort_analysis
    -- Omit customers whose first purchase was within the last 6 months
    WHERE
        orderdate = last_purchase_date AND
        first_purchase_date < last_order_date - INTERVAL '6 months'
)

SELECT
    cohort_year,
    customer_status,
    COUNT(customer_status) AS num_customers,
    SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS customers_per_cohort,
    ROUND(COUNT(customer_status) / SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) * 100,2) AS status_percentage,
    -- Note the need for two aggregations: one for the windows function, one for the GROUP BY
    SUM(COUNT(customerkey)) OVER() AS total_customers
FROM
    return_status
GROUP BY
    cohort_year,customer_status




