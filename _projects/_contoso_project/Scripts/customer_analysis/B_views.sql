/* VIEWS
	--Simplifies complex queries by storing them as re-usable, named objects
	--Ensures consistency and readability when multiple queires rely on the same logic
	--Enhance security by restricting access to specific rows/columns
	--Improve maintainability by centralising changes to the query logic
	--Once executed, the views appear in the Views folder within the database schema
*/

CREATE VIEW daily_revenue AS
SELECT 
	orderdate,
	sum(quantity * netprice / exchangerate) AS net_revenue
FROM
	sales s
GROUP BY
	orderdate

SELECT * FROM daily_revenue -- Use like any other table;

DROP VIEW daily_revenue; -- Delete a view
