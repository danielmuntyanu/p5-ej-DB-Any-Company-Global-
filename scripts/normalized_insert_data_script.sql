INSERT INTO continents (continent)
SELECT DISTINCT continent FROM sales_not_normalized;

INSERT INTO countries (country_code, country, continent_id)
SELECT snn.country_code, snn.country, c.continent_id 
FROM sales_not_normalized snn JOIN continents c
ON snn.continent = c.continent;

INSERT INTO cities (city, country_code)
SELECT snn.city, c.country_code
FROM sales_not_normalized snn JOIN countries c
ON snn.country_code = c.country_code;

INSERT INTO food_categories (food_category) 
SELECT DISTINCT food_category FROM sales_not_normalized;

INSERT INTO food_subcategories (food_subcategory, food_category_id)
SELECT snn.food_subcategory, fc.food_category_id 
FROM sales_not_normalized snn JOIN food_categories fc
ON snn.food_category = fc.food_category;

INSERT INTO sales (date, unit_sales) 
SELECT date, unit_sales FROM sales_not_normalized;

INSERT INTO food_sales (sale_id, food_subcategory_id) 
SELECT s.sale_id, fs.food_subcategory_id
FROM sales s JOIN sales_not_normalized snn 
ON s.date = snn.date 
JOIN food_subcategories fs 
ON fs.food_subcategory = snn.food_subcategory;

INSERT INTO cities_sales (sale_id, city_id) 
SELECT s.sale_id, c.city_id 
FROM sales s JOIN sales_not_normalized snn 
ON s.date = snn.date 
JOIN cities c 
ON c.city = snn.city;

DROP TABLE sales_not_normalized;

