-- Prefix aliases
--
-- New in DuckDB 2.0. The name first and the expression after it: "name: expression"
-- instead of "expression AS name". Tables can be named the same way.

SELECT who: name,
       mph: (speed / 1.609)::INT,
       pounds: (kg * 2.205)::INT
FROM team: reindeer;

-- Challenge
--
-- Every child's name, and how many wishes they have. (The names of your columns are
-- not checked, but give them some with a colon.)

SELECT child: name,
       wishes: len(wishes)
FROM children;
