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
