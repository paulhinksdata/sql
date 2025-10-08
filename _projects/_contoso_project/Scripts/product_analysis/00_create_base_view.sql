 
CREATE OR REPLACE VIEW base_data AS
	SELECT
        EXTRACT(YEAR FROM sales.orderdate) AS year_of_sale,
        TO_CHAR(sales.orderdate, 'Month') AS month_of_sale,
        product.categoryname AS p_cat,
        product.subcategoryname AS p_scat,
        product.productname AS p,
		COUNT(sales.productkey) AS products_sold,
		SUM(sales.quantity * sales.netprice / sales.exchangerate) AS net_revenue
	FROM sales
	INNER JOIN product ON sales.productkey = product.productkey
	GROUP BY 1, 2, 3, 4, 5;


SELECT * FROM base_data

DROP VIEW base_data










