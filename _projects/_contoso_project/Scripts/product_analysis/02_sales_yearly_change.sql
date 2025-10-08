WITH av AS (
    SELECT
        year_of_sale,
        SUM(net_revenue) AS annual_revenue
    FROM
        base_data
    GROUP BY
        year_of_sale
)

SELECT
    *,
    LAG(annual_revenue) OVER() as previous_year,
    (annual_revenue-LAG(annual_revenue) OVER())/LAG(annual_revenue) OVER() AS delta
FROM
    av