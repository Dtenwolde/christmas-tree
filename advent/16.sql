-- PIVOT
--
-- From long to wide: a column for every kind of present, a row for every elf.

PIVOT presents
ON kind
USING sum(kg)
GROUP BY elf
ORDER BY elf;

-- Challenge
--
-- How many presents of each kind does every child get? A row for every child, a
-- column for every kind. (child, book, outdoor, science, toy)

PIVOT presents
ON kind
USING count()
GROUP BY child;
