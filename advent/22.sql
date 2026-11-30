-- Variables and $name
--
-- New in DuckDB 2.0. SET VARIABLE keeps a value for the queries after it, and $name
-- now reads it back (before: getvariable('name')). It is how this page tells the
-- tree the size of your window: on the page, try SELECT $rows, $cols.

SET VARIABLE heavy = 2;

SELECT child, gift, kg
FROM presents
WHERE kg > $heavy
ORDER BY kg DESC;

-- Challenge
--
-- Keep Rudolph's speed in a variable, then list the reindeer that are faster than
-- he is. (name, speed)

SET VARIABLE rudolph = (SELECT speed FROM reindeer WHERE name = 'Rudolph');

SELECT name, speed
FROM reindeer
WHERE speed > $rudolph;

-- Harder challenge
--
-- Keep the names of the three fastest reindeer in a variable, as a list. Then
-- show every reindeer, and whether it is one of the three. (name, top3)

SET VARIABLE fastest = (SELECT max_by(name, speed, 3) FROM reindeer);

SELECT name,
       top3: name IN $fastest
FROM reindeer;
