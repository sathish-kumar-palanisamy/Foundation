/******************************************************************************************
  # IMDB Movies Database - SQL Assignment
  # Section 4: Movie Ratings & Title Insights (Q31 – Q38)
  # Focus:
  #   - Top-rated movies (avg_rating, median_rating)
  #   - Title-based filters (starts with 'The', etc.)
  #   - Year-wise best movies
  #   - Above-average movies
  #   - Most voted / popular movies
******************************************************************************************/
USE myda_imdb;

# Q31) List the top 10 movies based on average rating (with ranks).
#      If multiple movies share the same rank at position 10, include them all.

/* Output format:
+-------------------------------+------------+------------+
| title                         | avg_rating | movie_rank |
+-------------------------------+------------+------------+
| Fan                           |    9.6     |     1      |
| The Shawshank Redemption      |    9.5     |     2      |
| ...                           |    ...     |    ...     |
+-------------------------------+------------+------------+
*/
-- Type your code below:






# Q32) Summarise the ratings table based on movie counts by median_rating.
/* Output format:
+---------------+-------------+
| median_rating | movie_count |
+---------------+-------------+
|      1        |     105     |
|      2        |     210     |
|      3        |     340     |
|  ...          |     ...     |
+---------------+-------------+
*/
-- Type your code below:






# Q33) Find all movies (with genre) whose title starts with 'The' and have average rating > 8.
/* Output format:
+-----------------------------+------------+-----------+
| title                       | avg_rating | genre     |
+-----------------------------+------------+-----------+
| Theeran                     |    8.3     | Thriller  |
| The Dark Knight             |    9.0     | Action    |
| The Godfather               |    9.2     | Crime     |
+-----------------------------+------------+-----------+
*/
-- Type your code below:






# Q34) List the top 5 movies based on median_rating (with ranks).
#      If multiple movies share rank 5, include all of them.

/* Output format:
+-----------------------------+---------------+------------+
| title                       | median_rating | median_rank|
+-----------------------------+---------------+------------+
| Movie A                     |      10       |     1      |
| Movie B                     |       9       |     2      |
| ...                         |      ...      |    ...     |
+-----------------------------+---------------+------------+
*/
-- Type your code below:







# Q35) For each year, find the highest-rated movie by average rating.
#      Show: year, title, avg_rating.
#      If multiple movies tie for top rating in a year, include them all.

/* Output format:
+------+-----------------------------+------------+
| year | title                       | avg_rating |
+------+-----------------------------+------------+
| 2017 | Movie A                     |    9.1     |
| 2018 | Movie B                     |    9.0     |
| 2019 | Movie C                     |    8.9     |
+------+-----------------------------+------------+
*/
-- Type your code below:






# Q36) Find all movies whose average rating is above the overall average rating of all movies.
/* Output format:
+-----------------------------+------------+
| title                       | avg_rating |
+-----------------------------+------------+
| Movie A                     |    8.4     |
| Movie B                     |    8.2     |
| ...                         |    ...     |
+-----------------------------+------------+
*/
-- Type your code below:





# Q37) For each median_rating, find the average of avg_rating and total number of movies.
#      This helps to see if avg_rating aligns with median_rating.

/* Output format:
+---------------+------------------+-------------+
| median_rating | avg_of_avg_rating| movie_count |
+---------------+------------------+-------------+
|      1        |       1.40       |    105      |
|      2        |       2.10       |    210      |
|      3        |       3.00       |    340      |
|  ...          |       ...        |    ...      |
+---------------+------------------+-------------+
*/
-- Type your code below:






# Q38) Find the top 10 most voted movies (by total_votes) and show their ratings.
/* Output format:
+-----------------------------+-------------+------------+
| title                       | total_votes | avg_rating |
+-----------------------------+-------------+------------+
| Avengers: Endgame           |   985432    |    8.4     |
| Inception                   |   875321    |    8.8     |
| ...                         |    ...      |    ...     |
+-----------------------------+-------------+------------+
*/
-- Type your code below:





