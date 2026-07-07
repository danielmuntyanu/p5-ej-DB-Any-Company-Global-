# Factoria F5 - Exercise: Database Normalization - Any Company Global

## Description (es)
1. Crea una base de datos SQLite con DBeaver. Nombre: db_any_company_global
2. Crea la tabla "sales_not_normalized" (ver script proporcionado)
Inserta los datos en la tabla "sales_not_normalized" (ver script proporcionado)
3. Realiza un diagrama de la normalización de la tabla (Diagrama de Chen - Entidad Relación - Info). Utiliza draw.io
4. Normaliza la base de datos sin perder las relaciones en DBeaver (En la sección diagrama de la base de datos) (Pista: PK (primary key), FK, (foreign key))
5. Crea un script para obtener el país donde se realizo la venta con id 3. Output esperado: Canada
6. Crea un repositorio con el Readme
7. Inserta en el Readme la descripción del ejercicio así como los diagramas creados (screenshots) y el script SQL final


## Diagram de Chen
![Diagram de Chen](assets/diagram-de-chen.svg)

## Diagram ERD
![Diagram ERD](assets/diagram-ERD.png)

## Scrtipts

### Normalization
```sql

CREATE TABLE food_categories (
	food_category_id INTEGER PRIMARY KEY AUTOINCREMENT,
	food_category VARCHAR(50)
);

CREATE TABLE food_subcategories (
	food_subcategory_id INTEGER PRIMARY KEY AUTOINCREMENT,
	food_subcategory VARCHAR(50),
	food_category_id INTEGER,
	FOREIGN KEY (food_category_id) REFERENCES food_categories(food_category_id)
);

CREATE TABLE continents (
	continent_id INTEGER PRIMARY KEY AUTOINCREMENT,
	continent VARCHAR(50)
);


CREATE TABLE countries (
	country_id INTEGER PRIMARY KEY AUTOINCREMENT,
	country_code CHAR(10),
	country VARCHAR(50), 
	continent_id INTEGER,
	FOREIGN KEY (continent_id) REFERENCES continents(continent_id)
);


CREATE TABLE cities (
	city_id INTEGER PRIMARY KEY AUTOINCREMENT,
	city VARCHAR(50), 
	country_code CHAR(10),
	FOREIGN KEY (country_code) REFERENCES countries(country_code)
);

CREATE TABLE food_sales (
	sale_id INTEGER,
	food_subcategory_id INTEGER,
	PRIMARY KEY (sale_id, food_subcategory_id),
	FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
	FOREIGN KEY (food_subcategory_id) REFERENCES food_subcategories(food_subcategory_id)
);

CREATE TABLE cities_sales (
	sale_id INTEGER,
	city_id INTEGER,
	PRIMARY KEY (sale_id, city_id),
	FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
	FOREIGN KEY (city_id) REFERENCES cities(city_id)
);

CREATE TABLE sales (
	sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
	date DATE,
	unit_sales BIGINT,
	FOREIGN KEY (sale_id) REFERENCES cities_sales(sale_id),
	FOREIGN KEY (sale_id) REFERENCES food_sales(sale_id)
);
```

### Data insertion
```sql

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
```

### Counrty selection script
```sql
SELECT co.country 
FROM sales s 
JOIN cities_sales cs
ON s.sale_id = cs.sale_id
JOIN cities ci
ON cs.city_id = ci.city_id 
JOIN countries co 
ON ci.country_code = co.country_code
WHERE s.sale_id = 3;
```

### Output screenshot
![Output screenshot](assets/result_of_selection.png)

