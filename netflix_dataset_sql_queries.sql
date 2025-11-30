SELECT * FROM netflix limit 10

--Q1. What is the distribution of Movies vs TV Shows across top 10 countries by content volume?
SELECT 
    country,
    type,
    COUNT(*) as content_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY country), 2) as percentage
FROM netflix 
WHERE country IN (
    SELECT country 
    FROM netflix 
    WHERE country != 'Unknown' 
    GROUP BY country 
    ORDER BY COUNT(*) DESC 
    LIMIT 10
)
GROUP BY country, type
ORDER BY country, content_count DESC;

--Q2. What are the top 3 most popular genres in each of the major content-producing countries?
WITH country_genres AS (
    SELECT 
        country,
        listed_in,
        COUNT(*) as genre_count,
        ROW_NUMBER() OVER(PARTITION BY country ORDER BY COUNT(*) DESC) as rank
    FROM netflix
    WHERE country IN ('United States', 'India', 'United Kingdom', 'Canada', 'France')
    GROUP BY country, listed_in
)
SELECT country, listed_in as genre, genre_count
FROM country_genres
WHERE rank <= 3
ORDER BY country, rank;

--Q3. How does the age group distribution differ between Movies and TV Shows?
SELECT 
    type,
    age_group,
    COUNT(*) as content_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY type), 2) as percentage
FROM netflix
WHERE age_group IS NOT NULL
GROUP BY type, age_group
ORDER BY type, content_count DESC;

--Q4. Which age groups are underserved in key international markets?
WITH market_age_analysis AS (
    SELECT 
        country,
        age_group,
        COUNT(*) as content_count,
        ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY country), 2) as market_percentage
    FROM netflix
    WHERE country IN ('United States', 'India', 'United Kingdom', 'Japan', 'South Korea')
      AND age_group IS NOT NULL
    GROUP BY country, age_group
)
SELECT 
    country,
    age_group,
    content_count,
    market_percentage,
    CASE 
        WHEN market_percentage < 10 THEN 'UNDERSERVED'
        WHEN market_percentage > 30 THEN 'OVERSERVED'
        ELSE 'BALANCED'
    END as opportunity_status
FROM market_age_analysis
ORDER BY country, market_percentage DESC;

--Q5. How have popular genres changed over the past 5 years?
SELECT 
    release_year,
    listed_in as genre,
    COUNT(*) as content_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY release_year), 2) as yearly_percentage
FROM netflix
WHERE release_year >= 2016 
  AND release_year <= 2021
  AND listed_in IN ('Dramas', 'Comedies', 'Documentaries', 'International Movies', 'TV Dramas')
GROUP BY release_year, listed_in
ORDER BY release_year DESC, content_count DESC;