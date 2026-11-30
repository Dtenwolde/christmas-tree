-- Grouping by unnest
--
-- New in DuckDB 2.0. A list column can be grouped by its elements: unnest goes
-- straight into the GROUP BY. Which wish is the most popular?

SELECT wish: unnest(wishes),
       children: count(),
       who: list(name)
FROM children
GROUP BY unnest(wishes)
ORDER BY children DESC, wish;

-- Challenge
--
-- Which words are there in the names of the presents, and how often does each
-- occur? (word, times) A name is cut into its words with split(gift, ' ').

SELECT word: unnest(split(gift, ' ')),
       times: count()
FROM presents
GROUP BY unnest(split(gift, ' '));
