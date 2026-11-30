-- COLUMNS()
--
-- One expression for many columns. COLUMNS picks them, here by a regular expression,
-- and the expression around it is repeated for each. In the alias, \0 is the
-- column's name.

SELECT min(COLUMNS('speed|kg')) AS 'least_\0',
       max(COLUMNS('speed|kg')) AS 'most_\0'
FROM reindeer;

-- Challenge
--
-- The average speed and the average weight of the reindeer, with one avg().

SELECT avg(COLUMNS('speed|kg'))
FROM reindeer;

-- Harder challenge
--
-- For every colour of nose: the lowest speed and weight and the highest speed and
-- weight, with one min() and one max().
-- (nose, lowest speed, lowest kg, highest speed, highest kg)

SELECT nose,
       min(COLUMNS('speed|kg')) AS 'lowest_\0',
       max(COLUMNS('speed|kg')) AS 'highest_\0'
FROM reindeer
GROUP BY ALL;
