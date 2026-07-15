-- Food Delivery Data Warehouse (Star Schema)
-- DimDate, DimFoodItem, DimCustomer, DimRestaurant, FactFoodSales

-- DROP TABLES (optional, for re-run)
-- DROP TABLE FactFoodSales;
-- DROP TABLE DimDate;
-- DROP TABLE DimFoodItem;
-- DROP TABLE DimCustomer;
-- DROP TABLE DimRestaurant;

USE dandes_db;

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

-- DimFoodItem
CREATE TABLE DimFoodItem (
    food_key    INT PRIMARY KEY,       -- surrogate key
    food_id     VARCHAR(20),           -- OLTP food item id
    food_name   VARCHAR(100),
    category    VARCHAR(50)            -- Main Dish / Snack / Beverage / Dessert
);

-- DimCustomer
CREATE TABLE DimCustomer (
    customer_key   INT PRIMARY KEY,
    customer_id    VARCHAR(20),        -- OLTP customer id
    customer_name  VARCHAR(100),
    city           VARCHAR(50),
    state          VARCHAR(50)
);

-- DimRestaurant
CREATE TABLE DimRestaurant (
    restaurant_key   INT PRIMARY KEY,
    restaurant_id    VARCHAR(20),      -- OLTP restaurant id
    restaurant_name  VARCHAR(100),
    cuisine          VARCHAR(50),
    city             VARCHAR(50)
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
(20250101, '2025-01-01', 'Monday',    'Jan', 'Q1', 2024),
(20250102, '2025-01-02', 'Tuesday',   'Jan', 'Q1', 2024),
(20250201, '2025-02-01', 'Thursday',  'Feb', 'Q1', 2024),
(20250210, '2025-02-10', 'Saturday',  'Feb', 'Q1', 2024),
(20250305, '2025-03-05', 'Tuesday',   'Mar', 'Q1', 2024);

-- DimFoodItem
INSERT INTO DimFoodItem (food_key, food_id, food_name, category) VALUES
(10, 'F101', 'Chicken Biryani', 'Main Dish'),
(11, 'F102', 'Veg Burger',      'Snack'),
(12, 'F103', 'Coke',            'Beverage'),
(13, 'F104', 'Gulab Jamun',     'Dessert');


-- DimCustomer
INSERT INTO DimCustomer (customer_key, customer_id, customer_name, city, state) VALUES
(501, 'C1', 'Srinivs', 'Bangalore', 'KA'),
(502, 'C2', 'Vas', 'Hyderabad', 'TS'),
(503, 'C3', 'Sri', 'Chennai',   'TN'),
(504, 'C4', 'SD', 'Bangalore', 'KA');

-- DimRestaurant
INSERT INTO DimRestaurant (restaurant_key, restaurant_id, restaurant_name, cuisine, city) VALUES
(20, 'R1', 'Meghana Foods', 'Andhra',   'Bangalore'),
(21, 'R2', 'Truffles',      'American', 'Bangalore'),
(22, 'R3', 'Paradise',      'Biryani',  'Hyderabad');

-- 4) Insert Fact Data  --

-- FactFoodSales: 8 sample food sales rows

INSERT INTO FactFoodSales (sale_id, date_key, food_key, customer_key, restaurant_key, quantity, amount) VALUES
(1, 20250101, 10, 501, 20, 2,  500.00),  -- Srinivas bought 2 Chicken Biryani from Meghana
(2, 20250101, 12, 501, 20, 2,  120.00),  -- Srinivas bought 2 Coke from Meghana
(3, 20250101, 11, 502, 21, 1,  180.00),  -- Vas bought 1 Veg Burger from Truffles
(4, 20250102, 10, 504, 20, 1,  250.00),  -- SD bought 1 Chicken Biryani from Meghana
(5, 20250201, 13, 503, 22, 2,  140.00),  -- Sri bought 2 Gulab Jamun from Paradise
(6, 20250210, 10, 502, 22, 1,  260.00),  -- Vas bought 1 Chicken Biryani from Paradise
(7, 20250305, 11, 501, 21, 2,  360.00),  -- Srinivas bought 2 Veg Burger from Truffles
(8, 20250305, 12, 504, 21, 1,   60.00);  -- SD bought 1 Coke from Truffles


select * from DimDate;
select * from DimFoodItem;
select * from DimCustomer;
select * from DimRestaurant;

select * from FactFoodSales;



-- 5) Analytical Queries (10) With Expected Answers

-- Q1) Overall total quantity and total sales amount

SELECT
    SUM(quantity) AS total_quantity,
    SUM(amount)   AS total_sales_amount
FROM FactFoodSales;

-- Q2) Total sales amount by Month & Year

SELECT
    d.year,
    d.month_name,
    SUM(f.amount) AS monthly_sales
FROM FactFoodSales f
JOIN DimDate d ON f.date_key = d.date_key
GROUP BY d.year, d.month_name
ORDER BY d.year,
         FIELD(d.month_name, 'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec');



-- Q3) Top 3 food items by total revenue

SELECT
    fi.food_name,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimFoodItem fi ON f.food_key = fi.food_key
GROUP BY fi.food_name
ORDER BY total_revenue DESC
LIMIT 3;




-- Q4) Total revenue by food category

SELECT
    fi.category,
    SUM(f.amount) AS total_revenue
FROM FactFoodSales f
JOIN DimFoodItem fi ON f.food_key = fi.food_key
GROUP BY fi.category
ORDER BY total_revenue DESC;


-- Q5) Total quantity and amount by Customer City

SELECT
    c.city,
    SUM(f.quantity) AS total_quantity,
    SUM(f.amount)   AS total_amount
FROM FactFoodSales f
JOIN DimCustomer c ON f.customer_key = c.customer_key
GROUP BY c.city
ORDER BY total_amount DESC;


-- Q6) Restaurant-wise total sales amount

SELECT
    r.restaurant_name,
    SUM(f.amount) AS total_sales
FROM FactFoodSales f
JOIN DimRestaurant r ON f.restaurant_key = r.restaurant_key
GROUP BY r.restaurant_name
ORDER BY total_sales DESC;





-- Q7) Customer-wise total spend (Top customers)

SELECT
    c.customer_name,
    SUM(f.amount) AS total_spent
FROM FactFoodSales f
JOIN DimCustomer c ON f.customer_key = c.customer_key
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- Q8) Monthly revenue per Restaurant

SELECT
    r.restaurant_name,
    d.year,
    d.month_name,
    SUM(f.amount) AS monthly_restaurant_revenue
FROM FactFoodSales f
JOIN DimRestaurant r ON f.restaurant_key = r.restaurant_key
JOIN DimDate d ON f.date_key = d.date_key
GROUP BY r.restaurant_name, d.year, d.month_name
ORDER BY d.year,
         FIELD(d.month_name, 'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'),
         r.restaurant_name;

-- Q9) Cuisine-wise revenue
SELECT
    r.cuisine,
    SUM(f.amount) AS cuisine_revenue
FROM FactFoodSales f
JOIN DimRestaurant r ON f.restaurant_key = r.restaurant_key
GROUP BY r.cuisine
ORDER BY cuisine_revenue DESC;


-- Q10) Distinct customer count per Food Item
SELECT
    fi.food_name,
    COUNT(DISTINCT f.customer_key) AS distinct_customers
FROM FactFoodSales f
JOIN DimFoodItem fi ON f.food_key = fi.food_key
GROUP BY fi.food_name
ORDER BY distinct_customers DESC, fi.food_name;

