-- ASOF JOIN
--
-- Joins every row to the last row before it in time. How deep was the snow when
-- the sleigh landed? The snow was measured every three hours, the sleigh did not
-- wait for that.

SELECT town, arrived, measured, cm
FROM route
ASOF JOIN snowfall ON arrived >= measured
ORDER BY arrived;

-- Challenge
--
-- The other way around: for every measurement of the snow, the town where the
-- sleigh had landed last. A measurement from before the first landing has no
-- town and is left out. (measured, town)

SELECT measured, town
FROM snowfall
ASOF JOIN route ON measured >= arrived;
