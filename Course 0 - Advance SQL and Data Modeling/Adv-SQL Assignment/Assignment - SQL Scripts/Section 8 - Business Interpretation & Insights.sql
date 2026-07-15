/******************************************************************************************
  # IMDB Movies Database - SQL Assignment
  # Section 8: Business Interpretation & Insights (Q66 – Q75)
  # Focus:
  #   - Converting SQL outputs into business decisions
  #   - Genre & market selection strategy
  #   - Multilingual vs single-language performance
  #   - Revenue vs ratings correlation
  #   - Commercial + critical balance (votes + ratings)
******************************************************************************************/
USE myda_imdb;


# Q66) Based on data, which genre should Dandes Movies Company prioritize for highest audience engagement?
#      Use movie counts + average ratings.

/* Output format:
+-----------+---------------+-------------+
| genre     | movie_count   | avg_rating  |
+-----------+---------------+-------------+
| Drama     |     2312      |    7.40     |
| Comedy    |     1875      |    6.80     |
| ...       |      ...      |     ...     |
+-----------+---------------+-------------+
*/
-- Type your code below:





# Q67) Do multilingual movies perform better than single-language movies?
#      Define:
#         - Multilingual: languages contains a comma
#         - Single-language: otherwise

/* Output format:
+-------------------+-------------+
| movie_type        | avg_rating  |
+-------------------+-------------+
| Multilingual      |    7.32     |
| Single-language   |    6.85     |
+-------------------+-------------+
*/
-- Type your code below:



-- 📌 Insight:
-- If multilingual > single-language, Dandes Movies Company should plan multi-language releases (theatrical or OTT).


# Q68) Which production companies produce the most consistently high-rated movies?
#      Consider only companies with at least 5 movies.

/* Output format:
+------------------------+-------------+------------+
| production_company     | movie_count | avg_rating |
+------------------------+-------------+------------+
| Warner Bros            |     12      |    7.85    |
| A24                    |      7      |    7.60    |
+------------------------+-------------+------------+
*/
-- Type your code below:




-- 📌 Insight:
-- Shortlist the top few companies here as ideal long-term partners for Dandes Movies Company.


# Q69) Which countries produce the most “hit” movies (avg_rating > 8)?
/* Output format:
+-----------+-------------+
| country   | hit_movies  |
+-----------+-------------+
| USA       |    342      |
| India     |    201      |
+-----------+-------------+
*/
-- Type your code below:




-- 📌 Insight:
-- Top 3–5 countries here are prime markets for distribution, promotions, and co-productions.


# Q70) Which genres have the highest median rating?
/* Output format:
+-----------+------------------+
| genre     | median_rating    |
+-----------+------------------+
| Thriller  |       8.00       |
| Drama     |       7.20       |
+-----------+------------------+
*/
-- Type your code below:




-- 📌 Insight:
-- Genres at the top are more “consistent” in audience perception (less skewed by a few hits).


# Q71) Should Dandes Movies Company focus on shorter movies or longer movies, based on ratings?
#      Define:
#         - Short: duration < 100 minutes
#         - Long:  duration >= 100 minutes

/* Output format:
+-------------------+-------------+
| duration_type     | avg_rating  |
+-------------------+-------------+
| Short (<100m)     |    6.50     |
| Long (>=100m)     |    7.40     |
+-------------------+-------------+
*/
-- Type your code below:



-- 📌 Insight:
-- If long movies clearly win → Dandes Movies Company should plan deeper stories rather than very short films.


# Q72) Do high-income production houses produce higher-rated movies?
#      (Revenue-to-rating correlation per production company.)

/* Output format:
+------------------------+--------------+-------------+
| production_company     | avg_income   | avg_rating  |
+------------------------+--------------+-------------+
| Disney                 | 1200000000   |    7.90     |
| Warner Bros            |  950000000   |    7.80     |
+------------------------+--------------+-------------+
*/
-- Type your code below:




-- 📌 Insight:
-- Helps see whether “big money studios” also maintain quality or just do high-budget low-quality work.


# Q73) Which actors/actresses have the best balance of commercial success and critical rating?
#      (High total_votes + high avg_rating)

/* Output format:
+----------------------+--------------+------------+
| name                 | total_votes  | avg_rating |
+----------------------+--------------+------------+
| Tom Cruise           |  2345000     |    7.85    |
| Shah Rukh Khan       |  1872000     |    7.50    |
+----------------------+--------------+------------+
*/
-- Type your code below:





-- 📌 Insight:
-- These 4–5 names are ideal casting choices: both popular and well-rated.


# Q74) Which year–genre combinations produced the best average ratings?
#      Show top 10 (year, genre) pairs by avg_rating.

/* Output format:
+------+-----------+-------------+
| year | genre     | avg_rating  |
+------+-----------+-------------+
| 2019 | Thriller  |    7.92     |
| 2018 | Drama     |    7.81     |
+------+-----------+-------------+
*/
-- Type your code below:




-- 📌 Insight:
-- Great for planning “what genre in which year” style strategy (e.g., recent trend patterns).


# Q75) For Dandes Movies Company’s first movie, which country + genre combination looks safest?
#      (Use only combinations with at least 20 movies.)

/* Output format:
+-----------+-----------+-------------+-------------+
| country   | genre     | movie_count | avg_rating  |
+-----------+-----------+-------------+-------------+
| India     | Drama     |     220     |    7.40     |
| USA       | Thriller  |     180     |    7.35     |
+-----------+-----------+-------------+-------------+
*/
-- Type your code below:



-- 📌 Insight:
-- Top 3–5 rows here give “safe launch slots” like:
--   • India + Drama
--   • USA + Thriller
-- These are strong candidates for Dandes Movies Company’s first big project.
