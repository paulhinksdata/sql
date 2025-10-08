/* Test operation of view */

SELECT
	cohort_year,
	sum(total_revenue)
FROM 
	cohort_analysis ca
GROUP BY 
	cohort_year
ORDER BY
	cohort_year DESC;