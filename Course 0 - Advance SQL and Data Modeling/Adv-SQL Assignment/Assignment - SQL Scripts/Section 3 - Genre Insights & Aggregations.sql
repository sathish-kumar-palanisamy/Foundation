/******************************************************************************************
  # IMDB Movies Database - SQL Assignment
  # Section 3: Genre Insights & Aggregations (Q19 – Q30)
  # Focus:
  #   - Genre-level aggregations
  #   - GROUP BY, HAVING, COUNT, AVG
  #   - Window functions (running total, moving average)
  #   - Ranking genres
  #   - Categorizing movies using CASE
******************************************************************************************/
USE myda_imdb;


# Q19) For each genre, find the number of movies and the percentage of total movies.
/* Output format:
+-----------+-------------+----------------------+
| genre     | movie_count | movie_pct_of_total   |
+-----------+-------------+----------------------+
| Drama     |    4285     |        35.42         |
| Comedy    |    3000     |        24.80         |
| Thriller  |    2100     |        17.35         |
+-----------+-------------+----------------------+
*/
-- Type your code below:




# Q20) For each year, find the genre with the highest number of movies.
/* Output format:
+------+-----------+-------------+------------+
| year | genre     | movie_count | genre_rank |
+------+-----------+-------------+------------+
| 2017 | Drama     |    1500     |     1      |
| 2017 | Comedy    |    1200     |     2      |
| 2018 | Drama     |    1400     |     1      |
+------+-----------+-------------+------------+
-- (We keep only rank = 1 to show top genre per year.)
*/
-- Type your code below:





# Q21) For each genre, find the average and median rating of its movies.
/* Output format:
+-----------+------------------+--------------------+
| genre     | avg_rating       | avg_median_rating  |
+-----------+------------------+--------------------+
| Drama     |      7.25        |        7.00        |
| Thriller  |      7.45        |        7.00        |
| Comedy    |      6.80        |        6.00        |
+-----------+------------------+--------------------+
*/
-- Type your code below:






# Q22) For each genre, find the total votes received by all its movies.
/* Output format:
+-----------+----------------+
| genre     | total_votes    |
+-----------+----------------+
| Drama     |   12345678     |
| Thriller  |    9876543     |
| Action    |    8765432     |
+-----------+----------------+
*/
-- Type your code below:






# Q23) For each genre, how many movies are multilingual (more than one language)?
/* Output format:
+-----------+-------------------------+
| genre     | multilingual_movie_count|
+-----------+-------------------------+
| Drama     |          320            |
| Thriller  |          210            |
| Action    |          190            |
+-----------+-------------------------+
*/
-- Type your code below:






# Q24) Consider Thriller movies having at least 25,000 votes.
#      Classify them based on avg_rating into:
#         > 8   : Superhit
#         7–8   : Hit
#         5–7   : One-time-watch
#         < 5   : Flop

/* Output format:
+-------------------------+------------------+
| movie_name              | movie_category   |
+-------------------------+------------------+
| Get Out                 | Hit              |
| The Dark Knight         | Superhit         |
| ...                     | ...              |
+-------------------------+------------------+
*/
-- Type your code below:






# Q25) What is the genre-wise running total and moving average of the average movie duration?
#      Use average duration per genre, then apply window functions.

/* Output format:
+-----------+---------------+-------------------------+----------------------+
| genre     | avg_duration  | running_total_duration  | moving_avg_duration  |
+-----------+---------------+-------------------------+----------------------+
| Action    |    112.34     |        112.34           |        112.34        |
| Comedy    |     98.50     |        210.84           |        105.42        |
| Drama     |    106.77     |        317.61           |        105.87        |
+-----------+---------------+-------------------------+----------------------+
*/
-- Type your code below:






# Q26) Find the top 5 genres with the highest average movie rating.
/* Output format:
+-----------+------------------+
| genre     | avg_genre_rating |
+-----------+------------------+
| Mystery   |      8.10        |
| Thriller  |      7.95        |
| Drama     |      7.80        |
+-----------+------------------+
*/
-- Type your code below:




# Q27) For each genre, find the total number of hit movies (avg_rating ≥ 8).
/* Output format:
+-----------+------------------+
| genre     | hit_movie_count  |
+-----------+------------------+
| Drama     |       450        |
| Thriller  |       320        |
| Action    |       280        |
+-----------+------------------+
*/
-- Type your code below:






# Q28) Find all genres that have more than 1000 movies.
/* Output format:
+-----------+-------------+
| genre     | movie_count |
+-----------+-------------+
| Drama     |    2312     |
| Comedy    |    1875     |
+-----------+-------------+
*/
-- Type your code below:






# Q29) For each genre, find the longest movie (maximum duration) and its title.
/* Output format:
+-----------+----------------------------+----------+
| genre     | longest_movie              | duration |
+-----------+----------------------------+----------+
| Drama     | The Irishman               |   209    |
| Action    | Avengers: Endgame          |   181    |
+-----------+----------------------------+----------+
*/
-- Type your code below:





# Q30) Find the number of movies in each genre released in or after 2019.
/* Output format:
+-----------+-------------+
| genre     | movie_count |
+-----------+-------------+
| Drama     |    520      |
| Thriller  |    410      |
| Comedy    |    380      |
+-----------+-------------+
*/
-- Type your code below:





