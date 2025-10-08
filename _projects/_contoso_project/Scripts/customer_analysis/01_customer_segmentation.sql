WITH customer_ltv AS (
    SELECT
        customerkey,
        fullname,
        SUM(total_revenue) AS total_ltv 
    FROM
        cohort_analysis
    GROUP BY
        customerkey,
        fullname
    ORDER BY
        customerkey
), customer_segments AS (

    SELECT
        PERCENTILE_CONT(.25) WITHIN GROUP (ORDER BY total_ltv) AS ltv_25,
        PERCENTILE_CONT(.75) WITHIN GROUP (ORDER BY total_ltv) AS ltv_75,
        PERCENTILE_CONT(.50) WITHIN GROUP (ORDER BY total_ltv) AS ltv_median
    FROM
        customer_ltv
), segment_values AS (

    SELECT
        customer_ltv.*,
        CASE
            WHEN total_ltv < ltv_25 THEN '1 - Low Value'
            WHEN total_ltv <= ltv_75 THEN '2 - Mid Value'
            ELSE '3 - High Value'
        END AS customer_segment
    FROM
        customer_ltv,
        customer_segments
)

SELECT
    customer_segment,
    SUM(total_ltv) as segment_total_ltv,
    COUNT(customerkey) as num_of_customers,
    SUM(total_ltv)/ COUNT(customerkey) as segment_avg_ltv
FROM
    segment_values
GROUP BY
    customer_segment
ORDER BY
    customer_segment DESC;    