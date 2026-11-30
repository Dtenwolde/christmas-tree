-- A calendar from generate_series
--
-- A table of days out of nothing: generate_series counts in intervals too. This is
-- the calendar you are opening.

SELECT day: d::DATE,
       weekday: dayname(d),
       sleeps_left: DATE '2026-12-25' - d::DATE
FROM generate_series(DATE '2026-12-01', DATE '2026-12-24', INTERVAL 1 DAY) AS t(d);

-- Challenge
--
-- The four Sundays of Advent 2026: every seventh day from 29 November to
-- 20 December. (one column)

SELECT sunday: d::DATE
FROM generate_series(DATE '2026-11-29', DATE '2026-12-20', INTERVAL 7 DAY) AS t(d);

-- Harder challenge
--
-- How many Mondays, Tuesdays and so on do the 24 days of Advent 2026 have? The
-- weekdays with the most days first, and in alphabetical order among those that
-- have as many. (weekday, days)

SELECT weekday: dayname(d),
       days: count()
FROM generate_series(DATE '2026-12-01', DATE '2026-12-24', INTERVAL 1 DAY) AS t(d)
GROUP BY ALL
ORDER BY days DESC, weekday;
