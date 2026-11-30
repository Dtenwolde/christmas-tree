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

-- Harder challenge
--
-- Who made what for whom? A row for every child, a column for every elf, and in
-- it the gift that the elf made for the child: NULL where there is none.
-- (child, Alabaster, Bushy, Pepper)

PIVOT presents
ON elf
USING first(gift)
GROUP BY child;
