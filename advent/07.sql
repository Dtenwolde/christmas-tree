-- FILTER
--
-- An aggregate can look at only some of the rows of its group:
-- FILTER (WHERE ...).

SELECT elf,
       made: count(),
       wrapped: count() FILTER (WHERE wrapped),
       to_wrap: count() FILTER (WHERE NOT wrapped)
FROM presents
GROUP BY ALL
ORDER BY ALL;

-- Challenge
--
-- For every kind of present: how many there are, and how many of them weigh more
-- than 2 kg. (kind, presents, heavy)

SELECT kind,
       presents: count(),
       heavy: count() FILTER (WHERE kg > 2)
FROM presents
GROUP BY ALL;
