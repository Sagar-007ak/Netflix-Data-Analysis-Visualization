-- Netflix Data Analysis using SQL

-- Create a new database named 'net' for Netflix data analysis
CREATE DATABASE net;

-- Switch to the newly created 'net' database
USE net;

-- View the contents of the 'netflix' table (once it's populated)
SELECT * FROM netflix;

-- Create a table 'netflix' to store structured information about Netflix content
CREATE TABLE netflix (
    show_id VARCHAR(6),         -- Unique identifier for each show/movie
    types VARCHAR(10),          -- Type of content: 'Movie' or 'TV Show'
    title VARCHAR(150),         -- Title of the content
    director VARCHAR(210),      -- Director's name; may be 'Unknown' 
    casts TEXT,                 -- Main cast members
    country VARCHAR(150),       -- Country of origin
    date_added DATE,            -- Date when the content was added to Netflix
    release_year INT,           -- Original release year of the content
    rating VARCHAR(10),         -- Age rating (e.g., PG-13, TV-MA)
    duration VARCHAR(20),       -- Duration of the content (e.g., '90 min', '2 Seasons')
    genres TEXT,                -- Genres/categories the content belongs to
    description TEXT            -- Short description or summary of the content
);

-- Solutions of 12 business problems

-- 1. List all movies released in a specific year (e.g., 2020)

SELECT * FROM netflix
WHERE release_year = 2020;

-- 2. Find all content without a director

SELECT * FROM netflix
WHERE director = 'Unknown';

-- 3. Count the number of Movies vs TV Shows

SELECT types, COUNT(*) AS count FROM netflix
GROUP BY types;

-- 4. Count of shows released each year

SELECT release_year, COUNT(*) AS total_shows FROM netflix
GROUP BY release_year
ORDER BY release_year DESC;

-- 5. List all movies that are documentaries

SELECT * FROM netflix
WHERE types = 'Movie' AND genres LIKE '%Documentaries%';

-- 6. Count the number of content items in each genre

SELECT genres AS genre_group, COUNT(*) AS total_content FROM netflix
GROUP BY genres
ORDER BY total_content DESC;

-- 7. Find the most common rating for movies and TV shows

SELECT rating, COUNT(*) AS rating_count FROM netflix
WHERE rating IS NOT NULL
GROUP BY rating
ORDER BY rating_count DESC;

-- 8. List all TV shows with more than 3 seasons

SELECT * FROM netflix
WHERE types = 'TV Show' AND
CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 3;

-- 9. Find content added in the last 5 years

SELECT * FROM netflix
WHERE STR_TO_DATE(date_added, '%Y-%m-%d') >= CURDATE() - INTERVAL 5 YEAR;

-- 10. Find the top 10 actors who have appeared in the highest number of movies produced in India.

SELECT casts, COUNT(*) AS movie_count FROM netflix
WHERE types = 'Movie' AND country = 'India' AND casts IS NOT NULL
GROUP BY casts
ORDER BY movie_count DESC
LIMIT 10;

-- 11. Identify the longest movie

SELECT * FROM netflix
WHERE types = 'Movie'
ORDER BY CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) DESC
LIMIT 1;

-- 12. Find how many movies actor 'Vijay Sethupathi' appeared in last 10 years!

SELECT COUNT(*) AS movie_count FROM netflix
WHERE types = 'Movie' AND casts LIKE '%Vijay Sethupathi%'
AND release_year >= YEAR(CURDATE()) - 10;

-- End of reports


