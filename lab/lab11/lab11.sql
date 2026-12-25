.read movies.sql
.read data.sql
-- Lab 11: SQL Aggregation
-- The lines above create the tables used in this lab (don't change them):
-- movies.sql has titles, principals, and names (Questions 1-3), and data.sql
-- has finals and sizes (Questions 4-5) and original and code (Questions 6-7).
-- Q1: Movie characters with "dog" in their name
CREATE TABLE dog_movies AS
SELECT
  t.title,
  p.character
FROM
  titles AS t,
  principals AS p ON t.tconst = p.tconst
WHERE
  p.character LIKE "%dog%";

-- Q2: Actors who have been the lead in more than 10 movies
CREATE TABLE leads AS
SELECT
  name,
  COUNT(*) AS lead_roles
FROM
  principals AS p,
  names AS n ON p.nconst = n.nconst
WHERE
  ordering = 1
GROUP BY
  n.nconst
HAVING
  COUNT(*) > 10;

-- Q3: The number of movies over 3 hours long in each decade
CREATE TABLE long_movies AS
SELECT
  ((titles.year / 10 * 10) || "s") AS decade,
  COUNT(*)
FROM
  titles
WHERE
  runtime > 180
GROUP BY
  titles.year / 10 * 10;

-- Q4: The total number of seats for each course that uses at least two rooms
CREATE TABLE seats AS
SELECT
  course,
  SUM(s.seats)
FROM
  finals AS f,
  sizes AS s ON f.hall = s.room
GROUP BY
  course
HAVING
  COUNT(*) > 1;

-- Q5: The number of rooms each course shares with another course
CREATE TABLE shared AS
SELECT
  f1.course AS course,
  COUNT(DISTINCT (f1.hall)) AS shared
FROM
  finals AS f1,
  finals AS f2 ON f1.hall = f2.hall
WHERE
  f1.course != f2.course
GROUP BY
  f1.course;

-- Q6: The original message, decoded
CREATE TABLE decoded_once AS
SELECT
  y
FROM
  original AS o,
  code AS c ON o.word = c.x;

-- Q7: The original message, decoded twice
CREATE TABLE decoded_twice AS
SELECT
  b.y
FROM
  original AS o,
  code AS a,
  code AS b ON o.word = a.x
  AND a.y = b.x;