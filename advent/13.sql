-- Function chaining
--
-- Functions can be called with a dot, one after the other from left to right,
-- instead of from the inside out.

SELECT gift,
       label: gift.upper().replace(' ', '_'),
       words: gift.split(' ').len()
FROM presents
WHERE elf = 'Pepper';

-- Challenge
--
-- A code name for every elf: the name in capitals, backwards. Each elf once, in
-- alphabetical order of the code names.

SELECT DISTINCT code: elf.upper().reverse()
FROM presents
ORDER BY code;
