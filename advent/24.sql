-- A Christmas tree
--
-- How the tree on this page began: range for its rows, repeat for its shape. The
-- whole scene is the same idea with more patience, in one query: tree.sql.

SELECT tree: repeat(' ', 9 - i) || repeat('*', 2 * i + 1)
FROM range(10) AS t(i)
UNION ALL
SELECT repeat(' ', 8) || '|||';

-- Challenge
--
-- Your own: a tree of five rows made of the letter A, 1, 3, 5, 7 and 9 wide, each
-- row centred over the last one, and no spaces after the letters. No trunk.

SELECT tree: repeat(' ', 4 - i) || repeat('A', 2 * i + 1)
FROM range(5) AS t(i);

-- Harder challenge
--
-- A tree with a star and a trunk: a '*', under it seven rows of '^' that are
-- 1, 3, 5 and so on to 13 wide, and under those a '|'. Every row centred, and no
-- spaces after its last character.

SELECT tree: repeat(' ', 6) || '*'
UNION ALL
SELECT repeat(' ', 6 - i) || repeat('^', 2 * i + 1) FROM range(7) AS t(i)
UNION ALL
SELECT repeat(' ', 6) || '|';
