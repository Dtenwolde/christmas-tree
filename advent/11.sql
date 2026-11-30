-- QUALIFY
--
-- A WHERE for window functions. The heaviest present of every kind, without a
-- subquery.

SELECT kind, gift, kg
FROM presents
QUALIFY row_number() OVER (PARTITION BY kind ORDER BY kg DESC) = 1
ORDER BY kg DESC;

-- Challenge
--
-- For every child, their lightest present. (child, gift, kg)

SELECT child, gift, kg
FROM presents
QUALIFY row_number() OVER (PARTITION BY child ORDER BY kg) = 1;
