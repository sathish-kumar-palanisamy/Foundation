/******************************************************************************************
  # IMDB Movies Database - SQL Assignment
  # Section 5: Production House Analytics (Q39 – Q48)
  # Focus:
  #   - Ranking production houses
  #   - Revenue-based analysis
  #   - Hit-movie analysis (avg_rating > 8)
  #   - Genre-wise strengths of production houses
  #   - Identifying consistently high-performing companies
******************************************************************************************/
USE myda_imdb;


# Q39) Which production house has produced the most number of hit movies (avg_rating > 8)?
#      Show rank also. If more than one at rank 1, show all.

/* Output format:
+------------------------+-------------+-------------------+
| production_company     | movie_count | prod_company_rank |
+------------------------+-------------+-------------------+
| Dream Warrior Pictures |      3      |         1         |
| National Theatre Live  |      3      |         1         |
+------------------------+-------------+-------------------+
*/
-- Type your code below:




# Q40) Which are the top three production houses based on the total number of votes 
#      received by their movies?
/* Output format:
+------------------------+------------+-------------------+
| production_company     | vote_count | prod_comp_rank    |
+------------------------+------------+-------------------+
| Marvel Studios         |   985432   |         1         |
| Warner Bros.           |   865210   |         2         |
| Yash Raj Films         |   754321   |         3         |
+------------------------+------------+-------------------+
*/
-- Type your code below:






# Q41) Which are the five highest-grossing movies of each year that belong to the top three genres?
#      Top 3 genres = genres with highest movie count overall.

/* Output format:
+-----------+------+---------------------------+------------------------+-----------+
| genre     | year | movie_name                | worldwide_gross_income | movie_rank|
+-----------+------+---------------------------+------------------------+-----------+
| Drama     | 2017 | Movie A                   | $123,456,789           |     1     |
| Drama     | 2017 | Movie B                   | $ 98,000,000           |     2     |
| ...       | ...  | ...                       | ...                    |   ...     |
+-----------+------+---------------------------+------------------------+-----------+
*/
-- Type your code below:






# Q42) Which are the top two production houses that have produced the highest number of hits
#      (median_rating >= 8) among multilingual movies?
#      Multilingual = languages column contains a comma.

/* Output format:
+------------------------+-------------+-------------------+
| production_company     | movie_count | prod_comp_rank    |
+------------------------+-------------+-------------------+
| National Theatre Live  |     4       |         1         |
| Marvel Studios         |     3       |         2         |
+------------------------+-------------+-------------------+
*/
-- Type your code below:






# Q43) For each production house with at least 5 movies, find the average movie rating.
/* Output format:
+------------------------+-------------+------------+
| production_company     | movie_count | avg_rating |
+------------------------+-------------+------------+
| Marvel Studios         |     10      |    7.98    |
| Warner Bros.           |     15      |    7.85    |
+------------------------+-------------+------------+
*/
-- Type your code below:







# Q44) For each production house, find the total number of movies and the average duration.
/* Output format:
+------------------------+-------------+---------------+
| production_company     | movie_count | avg_duration  |
+------------------------+-------------+---------------+
| Marvel Studios         |     10      |    128.50     |
| Dharma Productions     |      7      |    135.20     |
+------------------------+-------------+---------------+
*/
-- Type your code below:






# Q45) Which production house released the highest number of movies in a single year?
#      If there is a tie, show all such (production_company, year) combinations.

/* Output format:
+------------------------+------+-------------+
| production_company     | year | movie_count |
+------------------------+------+-------------+
| Marvel Studios         | 2018 |      6      |
| Dharma Productions     | 2019 |      6      |
+------------------------+------+-------------+
*/
-- Type your code below:






# Q46) For each production house, find its highest-rated movie (by avg_rating).
#      If more than one movie shares the same highest rating, show all of them.

/* Output format:
+------------------------+-----------------------------+------------+
| production_company     | title                       | avg_rating |
+------------------------+-----------------------------+------------+
| Marvel Studios         | Avengers: Endgame           |    8.4     |
| Marvel Studios         | Avengers: Infinity War      |    8.4     |
| Yash Raj Films         | Chak De! India              |    8.2     |
+------------------------+-----------------------------+------------+
*/
-- Type your code below:







# Q47) Find the top 10 production houses by total worldwide gross income.
#      Use the numeric part of worldwide_gross_income (remove $, €, and commas).
/* Output format:
+------------------------+--------------------+
| production_company     | total_income_num   |
+------------------------+--------------------+
| Marvel Studios         |      3500000000    |
| Disney                 |      3200000000    |
| Warner Bros.           |      2900000000    |
+------------------------+--------------------+
*/
-- Type your code below:







# Q48) For the 'Thriller' genre, find the top 5 production houses by number of hit movies
#      (avg_rating > 8).
/* Output format:
+------------------------+-------------+
| production_company     | hit_movies  |
+------------------------+-------------+
| Marvel Studios         |      5      |
| National Theatre Live  |      4      |
| Blumhouse Productions  |      3      |
+------------------------+-------------+
*/
-- Type your code below:








