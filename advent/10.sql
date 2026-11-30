-- Top N: max(x, n) and max_by
--
-- The three fastest without a window function. max(x, 3) answers with a list, and
-- max_by(name, x, 3) with the names that belong to it. (max_by is also called
-- arg_max, and min_by arg_min.)

SELECT fastest: max(speed, 3),
       who: max_by(name, speed, 3),
       lightest: min_by(name, kg)
FROM reindeer;

-- Challenge
--
-- For every kind of present, its two heaviest gifts as a list, the heaviest first.
-- (kind, gifts)

SELECT kind,
       gifts: max_by(gift, kg, 2)
FROM presents
GROUP BY ALL;
