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
