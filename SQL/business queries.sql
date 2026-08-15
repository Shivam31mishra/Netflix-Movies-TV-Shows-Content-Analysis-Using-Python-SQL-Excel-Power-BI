-- Total Titles
SELECT
	COUNT(*) AS TOTAL_TITLES
FROM
	NETFLIX_TITLES;

-- Movies vs TV Shows
SELECT
	TYPE,
	COUNT(*) AS TOTAL_CONTENT
FROM
	NETFLIX_TITLES
GROUP BY
	TYPE;

-- Distinct Countries
SELECT DISTINCT
	PRIMARY_COUNTRY
FROM
	NETFLIX_TITLES
WHERE
	COUNTRY IS NOT NULL
ORDER BY
	PRIMARY_COUNTRY;

-- Distinct Ratings
SELECT DISTINCT
	RATING
FROM
	NETFLIX_TITLES
WHERE
	RATING IS NOT NULL
ORDER BY
	RATING;

-- Distinct Genres
SELECT DISTINCT
	PRIMARY_GENRE
FROM
	NETFLIX_TITLES
ORDER BY
	PRIMARY_GENRE;

-- Earliest & Latest Release Year
SELECT
	MIN(RELEASE_YEAR) AS EARLIEST_RELEASE_YEAR,
	MAX(RELEASE_YEAR) AS LATEST_RELEASE_YEAR
FROM
	NETFLIX_TITLES;

-- Movies Released After 2020
SELECT
	TITLE,
	RELEASE_YEAR
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND RELEASE_YEAR > 2020
ORDER BY
	RELEASE_YEAR;

-- TV Shows Released Before 2018
SELECT
	TITLE,
	RELEASE_YEAR
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Tv Show'
	AND RELEASE_YEAR < 2018
ORDER BY
	RELEASE_YEAR;

-- Titles Produced in India
SELECT
	TITLE,
	COUNTRY,
	RELEASE_YEAR
FROM
	NETFLIX_TITLES
WHERE
	COUNTRY LIKE '%India%'
ORDER BY
	RELEASE_YEAR DESC;

-- Titles Produced in United States
SELECT
	TITLE,
	COUNTRY
FROM
	NETFLIX_TITLES
WHERE
	COUNTRY LIKE '%United States%'
ORDER BY
	TITLE;

-- TV-MA Content
SELECT
	TITLE,
	TYPE,
	RATING
FROM
	NETFLIX_TITLES
WHERE
	RATING = 'Tv-Ma';

-- PG Rated Movies
SELECT
	TITLE,
	RELEASE_YEAR
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND RATING = 'Pg';

-- Movies Released Between 2015 and 2020
SELECT
	TITLE,
	RELEASE_YEAR
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND RELEASE_YEAR BETWEEN 2015 AND 2020
ORDER BY
	RELEASE_YEAR;

-- Top 10 Countries by Content
SELECT
	COUNTRY,
	COUNT(*) AS TOTAL_CONTENT
FROM
	NETFLIX_TITLES
WHERE
	COUNTRY IS NOT NULL
GROUP BY
	COUNTRY
ORDER BY
	TOTAL_CONTENT DESC
LIMIT
	10;

-- Top 10 Directors
SELECT
	DIRECTOR,
	COUNT(*) AS TOTAL_TITLES
FROM
	NETFLIX_TITLES
WHERE
	DIRECTOR IS NOT NULL
	AND DIRECTOR <> 'Unknown'
GROUP BY
	DIRECTOR
ORDER BY
	TOTAL_TITLES DESC
LIMIT
	10;

-- Genre-wise Content Count
SELECT
	PRIMARY_GENRE,
	COUNT(*) AS TOTAL_CONTENT
FROM
	NETFLIX_TITLES
GROUP BY
	PRIMARY_GENRE
ORDER BY
	TOTAL_CONTENT DESC;

-- Rating-wise Content Count
SELECT
	RATING,
	COUNT(*) AS TOTAL_CONTENT
FROM
	NETFLIX_TITLES
GROUP BY
	RATING
ORDER BY
	TOTAL_CONTENT DESC;

-- Release Year Trend
SELECT
	RELEASE_YEAR,
	COUNT(*) AS TOTAL_TITLES
FROM
	NETFLIX_TITLES
GROUP BY
	RELEASE_YEAR
ORDER BY
	RELEASE_YEAR;

-- Content Added by Year
SELECT
	ADDED_YEAR,
	COUNT(*) AS TITLES_ADDED
FROM
	NETFLIX_TITLES
WHERE
	DATE_ADDED IS NOT NULL
GROUP BY
	ADDED_YEAR
ORDER BY
	ADDED_YEAR;

-- Average Movie Duration
SELECT
	ROUND(AVG(DURATION_NUMBER), 2) AS AVERAGE_DURATION_MINUTES
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND DURATION_TYPE = 'Minutes'
	AND DURATION_NUMBER IS NOT NULL;

-- Longest Movie
SELECT
	TITLE,
	DURATION
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND DURATION_TYPE = 'Minutes'
	AND DURATION_NUMBER IS NOT NULL
ORDER BY
	DURATION_NUMBER DESC
LIMIT
	1;

-- Shortest Movie
SELECT
	TITLE,
	DURATION
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND DURATION_TYPE = 'Minutes'
	AND DURATION_NUMBER IS NOT NULL
ORDER BY
	DURATION_NUMBER ASC
LIMIT
	1;





 -- Directors with More Than 5 Titles
SELECT
    director,
    COUNT(*) AS Total_Titles
FROM netflix_titles
WHERE director IS NOT NULL
  AND director <> 'Unknown'
GROUP BY director
HAVING COUNT(*) > 5
ORDER BY Total_Titles DESC;


-- Countries with More Than 100 Titles
SELECT
    country,
    COUNT(*) AS Total_Titles
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
HAVING COUNT(*) > 100
ORDER BY Total_Titles DESC;

-- Ratings Having More Than 500 Titles
SELECT
    rating,
    COUNT(*) AS Total_Titles
FROM netflix_titles
GROUP BY rating
HAVING COUNT(*) > 500
ORDER BY Total_Titles DESC;


-- Movies Longer Than Average Duration
SELECT
	TITLE,
	DURATION,
	DURATION_NUMBER
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND DURATION_NUMBER > (
		SELECT
			AVG(DURATION_NUMBER)
		FROM
			NETFLIX_TITLES
		WHERE
			TYPE = 'Movie'
			AND DURATION_NUMBER IS NOT NULL
	)
ORDER BY
	DURATION_NUMBER DESC;

-- Rank Genres by Number of Titles
SELECT
    listed_in,
    COUNT(*) AS Total_Titles,
    RANK() OVER(ORDER BY COUNT(*) DESC) AS Genre_Rank
FROM netflix_titles
GROUP BY listed_in;


-- Dense Rank Countries
SELECT
    country,
    COUNT(*) AS Total_Titles,
    DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) AS Country_Rank
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country;


 -- Rank Directors
SELECT
    director,
    COUNT(*) AS Total_Titles,
    ROW_NUMBER() OVER(ORDER BY COUNT(*) DESC) AS Director_Rank
FROM netflix_titles
WHERE director IS NOT NULL
  AND director<>'Unknown'
GROUP BY director;


-- Top Release Years
SELECT
    release_year,
    COUNT(*) AS Total_Titles
FROM netflix_titles
GROUP BY release_year
ORDER BY Total_Titles DESC
LIMIT 10;

-- Running Total of Releases
SELECT
    release_year,
    COUNT(*) AS Titles_Per_Year,
    SUM(COUNT(*)) OVER(ORDER BY release_year) AS Running_Total
FROM netflix_titles
GROUP BY release_year;

 -- Percentage of Movies vs TV Shows
SELECT
    type,
    COUNT(*) AS Total,
    ROUND(COUNT(*)*100/
    (SELECT COUNT(*) FROM netflix_titles),2)
    AS Percentage
FROM netflix_titles
GROUP BY type;

-- Content Age Categories
SELECT
    title,
    release_year,
    CASE
        WHEN release_year>=2021 THEN 'New'
        WHEN release_year BETWEEN 2015 AND 2020 THEN 'Recent'
        WHEN release_year BETWEEN 2000 AND 2014 THEN 'Classic'
        ELSE 'Old'
    END AS Content_Category
FROM netflix_titles;


-- Movie Duration Categories
SELECT
	TITLE,
	DURATION,
	DURATION_NUMBER,
	CASE
		WHEN DURATION_NUMBER < 90 THEN 'Short Movie'
		WHEN DURATION_NUMBER BETWEEN 90 AND 120  THEN 'Medium Movie'
		ELSE 'Long Movie'
	END AS DURATION_CATEGORY
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND DURATION_NUMBER IS NOT NULL
ORDER BY
	DURATION_NUMBER;

-- Most Common Rating
SELECT
    rating,
    COUNT(*) AS Total
FROM netflix_titles
GROUP BY rating
ORDER BY Total DESC
LIMIT 1;

-- Titles Added Each Month
SELECT
	TO_CHAR(DATE_ADDED, 'Month') AS MONTH_NAME,
	COUNT(*) AS TITLES
FROM
	NETFLIX_TITLES
WHERE
	DATE_ADDED IS NOT NULL
GROUP BY
	EXTRACT(
		MONTH
		FROM
			DATE_ADDED
	),
	TO_CHAR(DATE_ADDED, 'Month')
ORDER BY
	EXTRACT(
		MONTH
		FROM
			DATE_ADDED
	);

-- Top 5 Years by Content Addition
SELECT
    EXTRACT(YEAR FROM date_added)::INT AS added_year,
    COUNT(*) AS titles
FROM netflix_titles
WHERE date_added IS NOT NULL
GROUP BY EXTRACT(YEAR FROM date_added)
ORDER BY titles DESC
LIMIT 5;

-- CTE - Top Directors

WITH Director_Count AS
(
SELECT
director,
COUNT(*) AS Total_Titles
FROM netflix_titles
WHERE director IS NOT NULL
GROUP BY director
)

SELECT *
FROM Director_Count
ORDER BY Total_Titles DESC
LIMIT 10;

-- CTE - Top Countries
WITH Country_Count AS
(
SELECT
country,
COUNT(*) AS Total
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
)

SELECT *
FROM Country_Count
ORDER BY Total DESC
LIMIT 10;

-- CTE - Top Genres

WITH Genre_Count AS
(
SELECT
listed_in,
COUNT(*) AS Total
FROM netflix_titles
GROUP BY listed_in
)

SELECT *
FROM Genre_Count
ORDER BY Total DESC
LIMIT 10;

-- Top 3 Countries Using Window Function
WITH CountryRank AS
(
SELECT
country,
COUNT(*) AS Total,
RANK() OVER(ORDER BY COUNT(*) DESC) AS Ranking
FROM netflix_titles
GROUP BY country
)

SELECT *
FROM CountryRank
WHERE Ranking<=3;


-- Movies Above Average Duration
SELECT
	TITLE,
	DURATION
FROM
	NETFLIX_TITLES
WHERE
	TYPE = 'Movie'
	AND DURATION ~ '^\d+ min$'
	AND CAST(REPLACE(DURATION, ' min', '') AS INTEGER) > (
		SELECT
			AVG(CAST(REPLACE(DURATION, ' min', '') AS INTEGER))
		FROM
			NETFLIX_TITLES
		WHERE
			TYPE = 'Movie'
			AND DURATION ~ '^\d+ min$'
	)
ORDER BY
	CAST(REPLACE(DURATION, ' min', '') AS INTEGER) DESC;

	
-- Longest Movie in Each Rating
WITH
	MOVIEDURATION AS (
		SELECT
			RATING,
			TITLE,
			DURATION_NUMBER AS MINUTES,
			RANK() OVER (
				PARTITION BY
					RATING
				ORDER BY
					DURATION_NUMBER DESC
			) AS RNK
		FROM
			NETFLIX_TITLES
		WHERE
			TYPE = 'Movie'
			AND DURATION_NUMBER IS NOT NULL
	)
SELECT
	RATING,
	TITLE,
	MINUTES
FROM
	MOVIEDURATION
WHERE
	RNK = 1
ORDER BY
	RATING;

-- Top Genre in Each Country
SELECT
country,
listed_in,
COUNT(*) AS Total_Titles
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country,listed_in
ORDER BY country,Total_Titles DESC;


-- Business Summary
SELECT
	COUNT(*) AS TOTAL_TITLES,
	COUNT(*) FILTER (
		WHERE
			TYPE = 'Movie'
	) AS MOVIES,
	COUNT(*) FILTER (
		WHERE
			TYPE = 'TV Show'
	) AS TV_SHOWS,
	COUNT(DISTINCT COUNTRY) AS COUNTRIES,
	COUNT(DISTINCT RATING) AS RATINGS,
	MIN(RELEASE_YEAR) AS OLDEST_CONTENT,
	MAX(RELEASE_YEAR) AS LATEST_CONTENT
FROM
	NETFLIX_TITLES;

-- Executive Dashboard KPI Query
SELECT
    COUNT(*) AS total_content,

    COUNT(*) FILTER (WHERE type = 'Movie') AS movies,

    COUNT(*) FILTER (WHERE type = 'TV Show') AS tv_shows,

    ROUND(
        AVG(
            CAST(REPLACE(duration, ' min', '') AS INTEGER)
        ) FILTER (
            WHERE type = 'Movie'
              AND duration ~ '^\d+ min$'
        ),
        2
    ) AS avg_movie_duration,

    COUNT(DISTINCT country) AS total_countries,

    COUNT(DISTINCT listed_in) AS total_genres,

    COUNT(DISTINCT director) AS total_directors,

    MIN(release_year) AS earliest_release,

    MAX(release_year) AS latest_release

FROM netflix_titles;