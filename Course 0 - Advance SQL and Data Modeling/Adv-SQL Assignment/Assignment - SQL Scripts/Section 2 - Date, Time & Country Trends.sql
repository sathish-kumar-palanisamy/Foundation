/******************************************************************************************
  # IMDB Movies Database - SQL Assignment
  # Section 2: Date, Time & Country Trends (Q11 – Q18)
  # Focus:
  #   - Extracting year, month, and day from dates
  #   - Year-wise and month-wise trend analysis
  #   - Country-wise movie production trends
  #   - Range queries using dates
******************************************************************************************/
USE myda_imdb;

# Q11) For each year and country, how many movies were released?
/* Output format:
+------------+---------------------------+-------------+
| year       | country                   | movie_count |
+------------+---------------------------+-------------+
| 2017       | USA                       |     853     |
| 2017       | India                     |     347     |
| 2017       | UK                        |     151     |
| 2017       | Japan                     |     107     |
| 2017       | Canada                    |      85     |
+------------+---------------------------+-------------+
*/
-- Type your code below:






# Q12) How many movies released in each genre during March 2017 in the USA had more than 1,000 votes?
/* Output format:
+-----------+-------------+
| genre     | movie_count |
+-----------+-------------+
| Drama     |     24      |
| Comedy    |      9      |
| Action    |      8      |
+-----------+-------------+
*/
-- Type your code below:





# Q13) Of the movies released between 1 April 2018 and 1 April 2019 (inclusive),
#      how many were given a median rating of 8?
/* Output format:
+----------------------+
| movie_count          |
+----------------------+
|        361           |
+----------------------+
*/
-- Type your code below:





# Q14) Do German movies get more votes than Italian movies?
#     Compare the total votes for German vs Italian language movies.
/* Output format:
+------------+-------------+
| language   | total_votes |
+------------+-------------+
| German     |   4421525   |
| Italian    |   2003623   |
+------------+-------------+
*/
-- Type your code below:




-- From the result, you can decide if German > Italian in total votes.


# Q15) For each year, how many movies were released in India?
/* Output format:
+------------+-------------+
| year       | movie_count |
+------------+-------------+
| 2017       |    372      |
| 2018       |    387      |
| 2019       |    309      |
+------------+-------------+
*/
-- Type your code below:





# Q16) In the year 2019, how many movies were released in each month (across all countries)?
/* Output format:
+-----------+-------------+
| month_num | movie_count |
+-----------+-------------+
| 1         |     210     |
| 2         |     198     |
| 3         |     225     |
| ...       |     ...     |
+-----------+-------------+
*/
-- Type your code below:





# Q17) For each year, what is the average rating of movies produced in the USA?
/* Output format:
+------------+------------------+
| year       | avg_rating_usa   |
+------------+------------------+
| 2017       |      5.29        |
| 2018       |      5.30        |
| 2019       |      5.55        |
+------------+------------------+
*/
-- Type your code below:





# Q18) Find the top 6 (year, country) combinations with the highest number of hit movies (avg_rating > 8).
/* Output format:
+------------+---------------------------+-------------+
| year       | country                   | hit_movies  |
+------------+---------------------------+-------------+
| 2019       | India                     |      60     |
| 2018       | India                     |      33     |
| 2017       | India                     |      26     |
| 2019       | USA                       |      18     |
| 2018       | USA                       |      11     |
| 2017       | USA                       |       9     |
+------------+---------------------------+-------------+
*/
-- Type your code below:



