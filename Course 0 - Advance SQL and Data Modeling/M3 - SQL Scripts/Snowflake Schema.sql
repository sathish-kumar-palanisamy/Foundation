-- Food Delivery Data Warehouse (SnowFlake Schema)

-- DROP TABLES (optional, for re-run)
create database mydb;

USE mydb;

DROP TABLE FactFoodSales;
DROP TABLE DimFoodItem;
DROP TABLE DimFoodCategory;
DROP TABLE DimCustomer;
DROP TABLE DimCity;
DROP TABLE DimState;
DROP TABLE DimRestaurant;
DROP TABLE DimCuisine;
DROP TABLE DimDate;



-- 1) Dimension Tables –

-- DimDate
CREATE TABLE DimDate (
    date_key    INT PRIMARY KEY,      -- e.g., 20240101
    full_date   DATE,
    day_name    VARCHAR(10),
    month_name  VARCHAR(10),
    quarter     VARCHAR(2),
    year        INT
);


-- DimFoodCategory
CREATE TABLE DimFoodCategory (
    category_key   INT PRIMARY KEY,
    category_name  VARCHAR(50)
);


-- DimFoodItem
CREATE TABLE DimFoodItem (
    food_key     INT PRIMARY KEY,
    food_id      VARCHAR(20),
    food_name    VARCHAR(100),
    category_key INT,
    FOREIGN KEY (category_key) REFERENCES DimFoodCategory(category_key)
);

-- DimState
CREATE TABLE DimState (
    state_key    INT PRIMARY KEY,
    state_name   VARCHAR(50),
    country      VARCHAR(50)
);

-- DimCity
CREATE TABLE DimCity (
    city_key    INT PRIMARY KEY,
    city_name   VARCHAR(50),
    state_key   INT,
    FOREIGN KEY (state_key) REFERENCES DimState(state_key)
);

-- DimCustomer
CREATE TABLE DimCustomer (
    customer_key   INT PRIMARY KEY,
    customer_id    VARCHAR(20),
    customer_name  VARCHAR(100),
    city_key       INT,
    FOREIGN KEY (city_key) REFERENCES DimCity(city_key)
);

-- DimCuisine
CREATE TABLE DimCuisine (
    cuisine_key   INT PRIMARY KEY,
    cuisine_name  VARCHAR(50)
);

-- DimRestaurant
CREATE TABLE DimRestaurant (
    restaurant_key   INT PRIMARY KEY,
    restaurant_id    VARCHAR(20),
    restaurant_name  VARCHAR(100),
    cuisine_key      INT,
    city_key         INT,
    FOREIGN KEY (cuisine_key) REFERENCES DimCuisine(cuisine_key),
    FOREIGN KEY (city_key)    REFERENCES DimCity(city_key)
);


-- 2) Fact Table  --

-- FactFoodSales (grain = 1 row per food item per order)

CREATE TABLE FactFoodSales (
    sale_id         INT PRIMARY KEY,
    date_key        INT,
    food_key        INT,
    customer_key    INT,
    restaurant_key  INT,
    quantity        INT,
    amount          DECIMAL(12,2),     -- line-level revenue

    FOREIGN KEY (date_key)       REFERENCES DimDate(date_key),
    FOREIGN KEY (food_key)       REFERENCES DimFoodItem(food_key),
    FOREIGN KEY (customer_key)   REFERENCES DimCustomer(customer_key),
    FOREIGN KEY (restaurant_key) REFERENCES DimRestaurant(restaurant_key)
);

-- 3) Insert Dim Data  --

-- DimDate
INSERT INTO DimDate (date_key, full_date, day_name, month_name, quarter, year) VALUES
(20240101, '2024-01-01', 'Monday',   'Jan', 'Q1', 2024),
(20240102, '2024-01-02', 'Tuesday',  'Jan', 'Q1', 2024),
(20240201, '2024-02-01', 'Thursday', 'Feb', 'Q1', 2024),
(20240210, '2024-02-10', 'Saturday', 'Feb', 'Q1', 2024),
(20240305, '2024-03-05', 'Tuesday',  'Mar', 'Q1', 2024);

-- DimFoodCategory
INSERT INTO DimFoodCategory (category_key, category_name) VALUES
(101, 'Main Dish'),
(102, 'Snack'),
(103, 'Beverage'),
(104, 'Dessert');

-- DimFoodItem
INSERT INTO DimFoodItem (food_key, food_id, food_name, category_key) VALUES
(10, 'F101', 'Chicken Biryani', 101),
(11, 'F102', 'Veg Burger',      102),
(12, 'F103', 'Coke',            103),
(13, 'F104', 'Gulab Jamun',     104);

-- DimState
INSERT INTO DimState (state_key, state_name, country) VALUES
(1, 'Karnataka',  'India'),
(2, 'Telangana',  'India'),
(3, 'Tamil Nadu', 'India');

-- DimCity
INSERT INTO DimCity (city_key, city_name, state_key) VALUES
(11, 'Bangalore', 1),
(12, 'Hyderabad', 2),
(13, 'Chennai',   3);

-- DimCustomer
INSERT INTO DimCustomer (customer_key, customer_id, customer_name, city_key) VALUES
(501, 'C1', 'Srinivas',  11),  -- Bangalore, Karnataka
(502, 'C2', 'Vas',  12),  -- Hyderabad, Telangana
(503, 'C3', 'Sri',  13),  -- Chennai, Tamil Nadu
(504, 'C4', 'SD',  11);  -- Bangalore, Karnataka



-- DimCuisine
INSERT INTO DimCuisine (cuisine_key, cuisine_name) VALUES
(201, 'Andhra'),
(202, 'American'),
(203, 'Biryani');





-- DimRestaurant
INSERT INTO DimRestaurant (restaurant_key, restaurant_id, restaurant_name, cuisine_key, city_key) VALUES
(20, 'R1', 'Meghana Foods', 201, 11),  -- Andhra, Bangalore
(21, 'R2', 'Truffles',      202, 11),  -- American, Bangalore
(22, 'R3', 'Paradise',      203, 12);  -- Biryani, Hyderabad

-- 4) Insert Fact Data  --

-- FactFoodSales: 8 sample food sales rows

INSERT INTO FactFoodSales (sale_id, date_key, food_key, customer_key, restaurant_key, quantity, amount) VALUES
(1, 20240101, 10, 501, 20, 2,  500.00),  -- Srinivas bought 2 Chicken Biryani from Meghana
(2, 20240101, 12, 501, 20, 2,  120.00),  -- Srinivas bought 2 Coke from Meghana
(3, 20240101, 11, 502, 21, 1,  180.00),  -- Vas bought 1 Veg Burger from Truffles
(4, 20240102, 10, 504, 20, 1,  250.00),  -- SD bought 1 Chicken Biryani from Meghana
(5, 20240201, 13, 503, 22, 2,  140.00),  -- Sri bought 2 Gulab Jamun from Paradise
(6, 20240210, 10, 502, 22, 1,  260.00),  -- Vas bought 1 Chicken Biryani from Paradise
(7, 20240305, 11, 501, 21, 2,  360.00),  -- Srinivas bought 2 Veg Burger from Truffles
(8, 20240305, 12, 504, 21, 1,   60.00);  -- SD bought 1 Coke from Truffles





-- 5) Analytical Queries (10) With Answers

-- 1) Category-wise revenue
SELECT
    fc.category_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimFoodItem      fi ON f.food_key      = fi.food_key
JOIN DimFoodCategory  fc ON fi.category_key = fc.category_key
GROUP BY fc.category_name
ORDER BY total_revenue DESC;

-- 2) State-wise revenue

SELECT   s.state_name,  SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimCustomer cu ON f.customer_key = cu.customer_key
JOIN DimCity     ci ON cu.city_key    = ci.city_key
JOIN DimState    s  ON ci.state_key   = s.state_key
GROUP BY s.state_name
ORDER BY total_revenue DESC;

-- 3) City + Category revenue

SELECT  ci.city_name,  fc.category_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimCustomer     cu ON f.customer_key = cu.customer_key
JOIN DimCity         ci ON cu.city_key    = ci.city_key
JOIN DimFoodItem     fi ON f.food_key     = fi.food_key
JOIN DimFoodCategory fc ON fi.category_key = fc.category_key
GROUP BY ci.city_name, fc.category_name
ORDER BY ci.city_name, fc.category_name;


-- 4) Monthly revenue by State

SELECT
    d.year,
    d.month_name,
    s.state_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimDate     d  ON f.date_key      = d.date_key
JOIN DimCustomer cu ON f.customer_key  = cu.customer_key
JOIN DimCity     ci ON cu.city_key     = ci.city_key
JOIN DimState    s  ON ci.state_key    = s.state_key
GROUP BY d.year, d.month_name, s.state_name
ORDER BY d.year,
         FIELD(d.month_name, 'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'),
         s.state_name;

-- 5) Cuisine-wise revenue

SELECT
    cu.cuisine_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimRestaurant r  ON f.restaurant_key = r.restaurant_key
JOIN DimCuisine    cu ON r.cuisine_key    = cu.cuisine_key
GROUP BY cu.cuisine_name
ORDER BY total_revenue DESC;








-- 6) City-wise revenue

SELECT
    ci.city_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimCustomer cu ON f.customer_key = cu.customer_key
JOIN DimCity     ci ON cu.city_key    = ci.city_key
GROUP BY ci.city_name
ORDER BY total_revenue DESC;

-- 7) Restaurant-wise revenue

SELECT
    r.restaurant_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimRestaurant r ON f.restaurant_key = r.restaurant_key
GROUP BY r.restaurant_name
ORDER BY total_revenue DESC;

-- 8) Top 3 food items by revenue

SELECT
    fi.food_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimFoodItem fi ON f.food_key = fi.food_key
GROUP BY fi.food_name
ORDER BY total_revenue DESC
LIMIT 3;




-- 9) Top customers by total spend

SELECT
    cu.customer_name,
    SUM(f.amount) AS total_spent
FROM FactFoodSales f
JOIN DimCustomer cu ON f.customer_key = cu.customer_key
GROUP BY cu.customer_name
ORDER BY total_spent DESC;

-- 10) Monthly revenue by Cuisine

SELECT
    d.year,
    d.month_name,
    cu.cuisine_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimDate      d  ON f.date_key       = d.date_key
JOIN DimRestaurant r ON f.restaurant_key = r.restaurant_key
JOIN DimCuisine    cu ON r.cuisine_key   = cu.cuisine_key
GROUP BY d.year, d.month_name, cu.cuisine_name
ORDER BY d.year,
         FIELD(d.month_name, 'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'),
         cu.cuisine_name;









------------------------------------------------------------
-- Top Restaurant(s) in each City by Total Revenue
-- Q11) Top 1 restaurant in each city (by revenue)

WITH city_restaurant_revenue AS (
    SELECT
        ci.city_name,
        r.restaurant_name,
        SUM(f.amount) AS total_revenue
    FROM FactFoodSales f
    JOIN DimRestaurant r ON f.restaurant_key = r.restaurant_key
    JOIN DimCity      ci ON r.city_key       = ci.city_key
    GROUP BY ci.city_name, r.restaurant_name
),
ranked AS (
    SELECT
        city_name,
        restaurant_name,
        total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY city_name
            ORDER BY total_revenue DESC
        ) AS rn
    FROM city_restaurant_revenue
)
SELECT
    city_name,
    restaurant_name,
    total_revenue
FROM ranked
WHERE rn = 1
ORDER BY city_name;




-- Q12) Top 3 restaurants in each city (by revenue)

WITH city_restaurant_revenue AS (
    SELECT
        ci.city_name,
        r.restaurant_name,
        SUM(f.amount) AS total_revenue
    FROM FactFoodSales f
    JOIN DimRestaurant r ON f.restaurant_key = r.restaurant_key
    JOIN DimCity      ci ON r.city_key       = ci.city_key
    GROUP BY ci.city_name, r.restaurant_name
),
ranked AS (
    SELECT
        city_name,
        restaurant_name,
        total_revenue,
        DENSE_RANK() OVER (
            PARTITION BY city_name
            ORDER BY total_revenue DESC
        ) AS rnk
    FROM city_restaurant_revenue
)
SELECT
    city_name,
    restaurant_name,
    total_revenue,
    rnk
FROM ranked
WHERE rnk <= 3
ORDER BY city_name, rnk, restaurant_name;




