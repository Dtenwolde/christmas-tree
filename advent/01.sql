-- FROM first
--
-- A query can start with the table. Without a SELECT you get every column: this is
-- the whole query. With one, the two just swap places and the SELECT comes after
-- the FROM: FROM reindeer SELECT name, speed. Meet the reindeer.

FROM reindeer;

-- Challenge
--
-- The name and the town of every child, in a query that starts with FROM.

FROM children
SELECT name, town;
