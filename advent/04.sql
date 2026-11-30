-- ORDER BY ALL
--
-- Sort by every column, from left to right, without naming them again: a result that
-- reads the same every time. ORDER BY ALL DESC turns it around.

SELECT kind, gift, kg
FROM presents
ORDER BY ALL;

-- Challenge
--
-- The nose and the name of every reindeer, sorted by nose and then by name.

SELECT nose, name
FROM reindeer
ORDER BY ALL;

-- Harder challenge
--
-- How many presents of each kind are wrapped, and how many are not? Sorted by
-- all three columns. (kind, wrapped, presents)

SELECT kind, wrapped, presents: count()
FROM presents
GROUP BY ALL
ORDER BY ALL;
