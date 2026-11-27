-- EJERCICIO 1
SELECT title, revenue, budget
FROM movies
WHERE status = 'Released'
  AND revenue <= budget;

-- EJERCICIO 2
SELECT title, release_date
FROM movies
WHERE LOWER(title) LIKE '%terminator%';

-- EJERCICIO 3
SELECT title, runtime, vote_average
FROM movies
WHERE runtime > 120;

-- EJERCICIO 4
SELECT title, status, budget
FROM movies
WHERE status <> 'Released';

-- EJERCICIO 5
SELECT title, vote_average, overview
FROM movies
WHERE vote_average > 7
  AND LOWER(overview) LIKE '%god%';

-- EJERCICIO 6
SELECT title, vote_count, vote_average, release_date
FROM movies
WHERE vote_count > 1000
  AND vote_average <= 5;

-- EJERCICIO 7
SELECT title, popularity, release_date, vote_average
FROM movies
WHERE popularity > 100
  AND LOWER(overview) LIKE '%alien%';

-- EJERCICIO 8
SELECT title, vote_average, release_date
FROM movies
WHERE release_date < '1980-01-01';

-- EJERCICIO 9
SELECT title,
       LENGTH(tagline) AS tagline_length,
       popularity,
       tagline
FROM movies
WHERE LENGTH(tagline) > 100;

-- EJERCICIO 10
SELECT title, release_date, runtime, vote_average
FROM movies
WHERE runtime <= 60
  AND runtime > 0;
