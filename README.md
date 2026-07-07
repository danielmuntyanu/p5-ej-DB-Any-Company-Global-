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

CREATE TABLE sales (
	sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
	date DATE,
	unit_sales BIGINT,
	city_id INTEGER,
	food_subcategory_id INTEGER,
	FOREIGN KEY (city_id) REFERENCES cities(city_id),
	FOREIGN KEY (food_subcategory_id) REFERENCES food_subcategories(food_subcategory_id)
);

DROP TABLE sales_not_normalized;
```

### Data insertion
```sql
INSERT INTO continents (continent) VALUES ('Europe'), ('South America'), ('Notth America'), ('Oceania');

INSERT INTO countries (country_code, country, continent_id) VALUES 
('BEL', 'Belgium', 1), 
('BRA', 'Brazil', 2), 
('CAN', 'Canada', 3), 
('DEU', 'Germany', 1), 
('DNK', 'Denmark', 1), 
('FRA', 'France', 1), 
('IRL', 'Ireland', 1), 
('USA', 'United States', 3), 
('URY', 'Uruguay', 2), 
('WSM', 'Samoa', 4);

INSERT INTO cities (city, country_code) VALUES 
('Brussels', 'BEL'),
('Rio de Janeiro', 'BRA'),
('Vancouver', 'CAN'),
('Berlin', 'DEU'),
('Copenhagen', 'DNK'),
('Paris', 'FRA'),
('Dublin', 'IRL'),
('Washington D.C.', 'USA'),
('Montevideo', 'URY'),
('Apia', 'WSM');

INSERT INTO food_categories (food_category) VALUES
('Beverages'),
('Dairy'),
('Meats, eggs, and nuts'),
('Fruits'),
('Commercially prepared items');

INSERT INTO food_subcategories (food_subcategory, food_category_id) VALUES 
('Carbonated non-alcoholic', 1),
('Low-fat milk', 2),
('Nuts and seeds raw', 3),
('Fruit juice', 4),
('Packaged nuts', 5),
('Canned fruit juice', 4),
('Not sweet canned (soups, sauces, and more)', 5),
('Sweet ready-to-eat (bakery items)', 5),
('Not sweet packaged, snacks', 5),
('Sweet frozen (ice cream, frozen desserts)', 5);

INSERT INTO sales (date, unit_sales, city_id, food_subcategory_id) VALUES 
('2021-10-06', 1906983, 1, 1),
('2021-10-13', 652432000, 2, 2),
('2021-11-10', 354097000, 3, 3),
('2021-11-24', 132004000, 4, 4),
('2021-12-07', 80125000, 5, 5),
('2021-12-15', 754945000, 6, 6),
('2021-12-22', 112873000, 7, 7),
('2022-01-07', 90086000, 8, 8),
('2022-01-15', 140941000, 9, 9),
('2022-01-22', 6000000, 10, 10);
```

### Counrty selection script
```sql
SELECT (country) FROM countries WHERE country_id = 3;
```

### Output screenshot
![Output screenshot](assets/result_of_selection.png)

