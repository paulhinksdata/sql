SELECT
    p_cat,
    SUM(CASE WHEN year_of_sale = '2015' THEN net_revenue END) AS revenue_2015,
    SUM(CASE WHEN year_of_sale = '2016' THEN net_revenue END) AS revenue_2016,
    SUM(CASE WHEN year_of_sale = '2017' THEN net_revenue END) AS revenue_2017,
    SUM(CASE WHEN year_of_sale = '2018' THEN net_revenue END) AS revenue_2018,
    SUM(CASE WHEN year_of_sale = '2019' THEN net_revenue END) AS revenue_2019,
    SUM(CASE WHEN year_of_sale = '2020' THEN net_revenue END) AS revenue_2020,
    SUM(CASE WHEN year_of_sale = '2021' THEN net_revenue END) AS revenue_2021,
    SUM(CASE WHEN year_of_sale = '2022' THEN net_revenue END) AS revenue_2022,
    SUM(CASE WHEN year_of_sale = '2023' THEN net_revenue END) AS revenue_2023,
    SUM(CASE WHEN year_of_sale = '2024' THEN net_revenue END) AS revenue_2024
FROM base_data
GROUP BY
    p_cat