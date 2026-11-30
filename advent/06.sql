-- Reusable column aliases
--
-- An alias can be used at once, in the next expression of the same SELECT.

SELECT gift,
       grams: (kg * 1000)::INT,
       stamps: ceil(grams / 500)::INT,
       postage: stamps * 1.15
FROM presents;

-- Challenge
--
-- A reindeer pulls twice its own weight. Show each name, that load in kg, and how
-- many whole presents of 3 kg make up the load. (name, load, presents)

SELECT name,
       load: kg * 2,
       presents: load // 3
FROM reindeer;
