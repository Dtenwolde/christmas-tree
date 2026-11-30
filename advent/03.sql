-- GROUP BY ALL
--
-- Group by every column that is not aggregated, without naming any of them a second
-- time. And count() needs no star.

SELECT kind, wrapped, count() AS presents, sum(kg) AS kg
FROM presents
GROUP BY ALL;

-- Challenge
--
-- How many presents did each elf make, and how many kilograms is that together?
-- (elf, presents, kg)

SELECT elf, count() AS presents, sum(kg) AS kg
FROM presents
GROUP BY ALL;
