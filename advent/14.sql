-- List comprehensions
--
-- Python's list comprehension, in SQL: every element of a list changed, and only
-- those kept that pass the IF.

SELECT name, wishes,
       big_letters: [upper(w) FOR w IN wishes IF length(w) <= 6]
FROM children;

-- Challenge
--
-- For every child, how many letters each of their wishes has, as a list.
-- (name, lengths)

SELECT name,
       lengths: [length(w) FOR w IN wishes]
FROM children;
