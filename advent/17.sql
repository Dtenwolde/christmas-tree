-- UNPIVOT
--
-- From wide to long: a row for every measurement. COLUMNS names the columns to
-- stack, here all but the name.

UNPIVOT (SELECT name, speed, kg FROM reindeer)
ON COLUMNS(* EXCLUDE (name))
INTO NAME measure VALUE amount;

-- Challenge
--
-- The columns joined, speed and kg of the two reindeer whose nose is not black, one
-- number per row. (name, measure, amount: the measure is the column's name)

UNPIVOT (SELECT name, joined, speed, kg FROM reindeer WHERE nose <> 'black')
ON joined, speed, kg
INTO NAME measure VALUE amount;
