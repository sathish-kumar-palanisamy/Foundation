/******************************************************************************************
  # IMDB Movies Database - SQL Assignment
  # Section 1: Data Exploration & Data Quality (Q1 – Q10)
  # Focus:
  #   - Understanding table shapes
  #   - Checking NULLs and missing values
  #   - Basic filtering and column-level exploration
  #   - Distinct values
  #   - Data completeness checks
******************************************************************************************/
USE myda_imdb;

# Q1) Find the total number of rows in each table of the schema.
/* Output format:
+---------------------+-------------+
| table_name          | row_count   |
+---------------------+-------------+
| movie               |   7997      |
| genre               |  23684      |
| names               |  23432      |
| director_mapping    |   7997      |
| role_mapping        |  40000      |
| ratings             |   7600      |
+---------------------+-------------+
*/
-- Type your code below:




# Q2) Which columns in the movie table have NULL values? Show NULL count per column.
/* Output format:
+-----------------------+-------------+
| column_name           | null_count  |
+-----------------------+-------------+
| year                  |   650       |
| date_published        |   300       |
| duration              |    45       |
| country               |   780       |
| worldwide_gross_income|  1200       |
| languages             |   500       |
| production_company    |  1500       |
+-----------------------+-------------+
*/
-- Type your code below:




# Q3) Find the total number of movies released each year + month-wise trend.
/* Output format (part 1: year-wise):
+-----------+------------------+
| year      | number_of_movies |
+-----------+------------------+
| 2017      |      2134        |
| 2018      |      2100        |
| 2019      |      2050        |
+-----------+------------------+

Output format (part 2: month-wise):
+-----------+------------------+
| month_num | number_of_movies |
+-----------+------------------+
| 1         |      134         |
| 2         |      231         |
| 3         |      310         |
+-----------+------------------+
*/
-- Type your code below:

-- Part 1: Year-wise movies



-- Part 2: Month-wise movies




# Q4) How many movies were produced in USA or India in 2019?
/* Output format:
+-----------+-------------+
| country   | movie_count |
+-----------+-------------+
| USA       |    340      |
| India     |    420      |
+-----------+-------------+
*/
-- Type your code below:



# Q5) Find the unique list of genres in the dataset.
/* Output format:
+-----------+
| genre     |
+-----------+
| Drama     |
| Action    |
| Comedy    |
| Thriller  |
+-----------+
*/
-- Type your code below:



# Q6) Which genre had the highest number of movies produced overall?
/* Output format:
+-----------+-------------+------------+
| genre     | movie_count | genre_rank |
+-----------+-------------+------------+
| Drama     |    2312     |     1      |
+-----------+-------------+------------+
*/
-- Type your code below:




# Q7) How many movies belong to only one genre?
/* Output format:
+-------------+
| movie_count |
+-------------+
|    3050     |
+-------------+
*/
-- Type your code below:




# Q8) What is the average duration of movies in each genre?
/* Output format:
+-----------+---------------+
| genre     | avg_duration  |
+-----------+---------------+
| Drama     |    106.70     |
| Thriller  |    105.40     |
+-----------+---------------+
*/
-- Type your code below:






# Q9) Rank the ‘Thriller’ genre among all genres by number of movies.
/* Output format:
+-----------+-------------+------------+
| genre     | movie_count | genre_rank |
+-----------+-------------+------------+
| Thriller  |    1458     |     3      |
+-----------+-------------+------------+
*/
-- Type your code below:






# Q10) List the top 10 longest movies by duration along with their year.
/* Output format:
+------------+------------------------------+----------+------+
| movie_id   | title                        | duration | year |
+------------+------------------------------+----------+------+
| tt1234567  | Some Very Long Movie         |   210    | 2018 |
| tt2345678  | Another Long Movie           |   205    | 2019 |
| ...        | ...                          |   ...    | ...  |
+------------+------------------------------+----------+------+
*/
-- Type your code below:


