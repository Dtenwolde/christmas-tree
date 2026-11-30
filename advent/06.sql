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

-- Harder challenge
--
-- A reindeer pulls twice its own weight, and 1000 kg of presents are waiting.
-- Show each name, its load, how many trips it needs for the 1000 kg (a trip that
-- was started counts), and the kilometres of those trips at 12 km each: but only
-- the reindeer that need more than 4 trips. (name, load, trips, km)

SELECT name,
       load: kg * 2,
       trips: ceil(1000 / load)::INT,
       km: trips * 12
FROM reindeer
WHERE trips > 4;
