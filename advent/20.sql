-- NEAREST joins
--
-- New in DuckDB 2.0. Joins every row to its closest rows, by a distance or a
-- similarity of your choosing. Letters to the North Pole are not always spelled
-- the way the catalogue is.

SELECT asked, gift
FROM (VALUES ('telescoop'), ('ruber duk'), ('ice sckates'), ('stroybook')) AS letter(asked)
JOIN (SELECT DISTINCT gift FROM presents) AS catalogue
     NEAREST 1 BY SIMILARITY jaro_winkler_similarity(asked, gift);

-- Challenge
--
-- For every landing, the snow depth that was measured nearest to it in time,
-- before or after. (town, cm) The seconds between two moments: epoch(a - b).

SELECT town, cm
FROM route
JOIN snowfall NEAREST 1 BY DISTANCE abs(epoch(arrived - measured));

-- Harder challenge
--
-- Two measurements are better than one: for every landing, the average of the
-- two snow depths that were measured nearest to it in time. (town, cm)

SELECT town,
       cm: avg(cm)
FROM route
JOIN snowfall NEAREST 2 BY DISTANCE abs(epoch(arrived - measured))
GROUP BY ALL;
