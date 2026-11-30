-- SELECT * EXCLUDE and REPLACE
--
-- Every column but a few: EXCLUDE takes them out of the star. Every column, one of
-- them changed: REPLACE puts an expression in its place, under the same name. Here
-- without the year and the nose, and with the speed in miles per hour.

SELECT * EXCLUDE (joined, nose) REPLACE ((speed / 1.609)::INT AS speed)
FROM reindeer;

-- Challenge
--
-- Show the presents without the elf who made them, and with the weight in grams
-- instead of kilograms.

SELECT * EXCLUDE (elf) REPLACE ((kg * 1000)::INT AS kg)
FROM presents;

-- Harder challenge
--
-- Every present next to the child who gets it: all the columns of both tables,
-- but the child's name only once, and instead of the list of wishes how many
-- wishes there are. (the columns of presents, then age, town, wishes)

SELECT * EXCLUDE (name) REPLACE (len(wishes) AS wishes)
FROM presents
JOIN children ON child = name;
