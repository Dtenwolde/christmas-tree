-- UNION BY NAME
--
-- Stacks two results by the names of their columns, not by their position. A column
-- that one side does not have is NULL there.

SELECT name, speed, nose FROM reindeer WHERE nose <> 'black'
UNION ALL BY NAME
SELECT 'Olive' AS name, 'the other reindeer' AS known_as, 61 AS speed;

-- Challenge
--
-- One list of everybody: the children with their age, and under them the reindeer
-- with their weight. (name, age, kg)

SELECT name, age FROM children
UNION ALL BY NAME
SELECT name, kg FROM reindeer;
