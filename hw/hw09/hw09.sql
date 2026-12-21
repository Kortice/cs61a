-- Homework 9: SQL
-- Dogs, their parents, and size classifications (don't change these tables)
CREATE TABLE parents (parent TEXT, child TEXT);

INSERT INTO
  parents
VALUES
  ("ace", "bella"),
  ("ace", "charlie"),
  ("daisy", "hank"),
  ("finn", "ace"),
  ("finn", "daisy"),
  ("finn", "ginger"),
  ("ellie", "finn");

CREATE TABLE dogs (name TEXT, fur TEXT, height INTEGER);

INSERT INTO
  dogs
VALUES
  ("ace", "long", 26),
  ("bella", "short", 52),
  ("charlie", "long", 47),
  ("daisy", "long", 46),
  ("ellie", "short", 35),
  ("finn", "curly", 32),
  ("ginger", "short", 28),
  ("hank", "curly", 31);

CREATE TABLE sizes (size TEXT, min INTEGER, max INTEGER);

INSERT INTO
  sizes
VALUES
  ("toy", 24, 28),
  ("mini", 28, 35),
  ("medium", 35, 45),
  ("standard", 45, 60);

-- Q1: All dogs with parents ordered by decreasing height of their parent
CREATE TABLE by_parent_height AS
SELECT
  p.child
FROM
  parents AS p,
  dogs AS d ON p.parent = d.name
ORDER BY
  d.height DESC;

-- Q2: The size of each dog
CREATE TABLE size_of_dogs AS
SELECT
  d.name,
  s.size
FROM
  dogs AS d,
  sizes AS s ON s.min < d.height
  AND d.height <= s.max;

-- Q3: [Optional] Filling out this helper table is recommended
CREATE TABLE siblings AS
SELECT
  p.parent AS parent,
  d.name AS name,
  s.size AS size
FROM
  parents AS p,
  dogs AS d,
  sizes AS s ON p.child = d.name
  AND s.min < d.height
  AND d.height <= s.max
WHERE
  p.parent IN (
    SELECT
      p.parent
    FROM
      parents AS p,
      dogs AS d ON p.child = d.name
    GROUP BY
      p.parent
    HAVING
      COUNT(*) > 1
  );

-- Q3: Sentences about siblings that are the same size
CREATE TABLE sentences AS
SELECT
  "The two siblings, " || s1.name || " and " || s2.name || ", have the same size: " || s1.size
FROM
  siblings AS s1,
  siblings AS s2 ON s1.parent = s2.parent
WHERE
  s1.name < s2.name
  AND s1.size = s2.size;

-- Q4: Height range for each fur type where all of the heights differ by no more than 30% from the average height
CREATE TABLE fur_average AS
SELECT
  fur,
  AVG(height) * 0.7 AS lower_bound,
  AVG(height) * 1.3 AS upper_bound
FROM
  dogs
GROUP BY
  fur;

CREATE TABLE invalid_fur AS
SELECT
  d.fur
FROM
  dogs AS d,
  fur_average AS avg ON d.fur = avg.fur
WHERE
  d.height < avg.lower_bound
  OR d.height > avg.upper_bound;

CREATE TABLE low_variance AS
SELECT
  dogs.fur,
  MAX(dogs.height) - MIN(dogs.height) AS height_range
FROM
  dogs
WHERE
  dogs.fur NOT IN (
    SELECT
      *
    FROM
      invalid_fur
  )
GROUP BY
  dogs.fur;