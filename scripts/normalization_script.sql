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



