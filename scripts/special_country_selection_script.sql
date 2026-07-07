SELECT co.country 
FROM sales s 
JOIN cities_sales cs
ON s.sale_id = cs.sale_id
JOIN cities ci
ON cs.city_id = ci.city_id 
JOIN countries co 
ON ci.country_code = co.country_code
WHERE s.sale_id = 3;