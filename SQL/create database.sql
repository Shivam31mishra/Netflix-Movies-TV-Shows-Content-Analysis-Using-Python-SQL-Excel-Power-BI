-- 1. CREATE DATABASE
CREATE DATABASE NETFLIX_ANALYSIS;
USE NETFLIX_ANALYSIS;

-- 2. CREATE TABLE
CREATE TABLE netflix_titles (show_id VARCHAR(20) PRIMARY KEY,
    type VARCHAR(20),
    title VARCHAR(255),
    director TEXT,
    cast_actor TEXT,
    country TEXT,
    date_added DATE,
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT,
    Added_Year INT,
    Added_Month VARCHAR(20),
    Added_Quarter INT,
    Added_Day VARCHAR(20),
    Content_Age INT,
    Duration_Type VARCHAR(20),
    Duration_Number DECIMAL(10,2),
    Primary_Genre VARCHAR(100),
    Primary_Country VARCHAR(100),
    Genre_Count INT,
    Country_Count INT,
    Actor_Count INT
);

-- 3. CHECK TABLE
SELECT
	*
FROM
	NETFLIX_TITLES;