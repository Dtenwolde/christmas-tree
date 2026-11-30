# A Christmas tree, drawn by DuckDB

A Christmas scene that is the result of one SQL query, and an Advent calendar: from 1 to
24 December every day adds something to the scene and opens a door on a DuckDB trick, with
a challenge to try.

**<https://advent.duckdb.org>**

## In a terminal

Needs the [DuckDB](https://duckdb.org) command line, 2.0 or later.

    ./tree.sh                                # the scene, animated; Ctrl-C ends it
    DAY=7 ./tree.sh                          # as it will be on 7 December
    duckdb -list -noheader -f tree.sql       # one frame

    ./advent.sh                              # today's door: the trick and its challenge
    ./advent.sh 8                            # the door of 8 December
    ./advent.sh 8 answer                     # an answer, from the day after
    ./advent.sh list                         # the doors that are open so far
    ./advent.sh tables                       # the tables the challenges are about
    duckdb -init advent/north-pole.sql       # a shell with the tables, to try a challenge

## The page, on your own machine

    python3 -m http.server --bind 127.0.0.1

Then open <http://127.0.0.1:8000/>. On your own machine `?day=7` at the end of the address
shows the page as on 7 December.

## The files

| File | What |
| --- | --- |
| `tree.sql` | the scene: one query that draws the moment it is asked |
| `index.html` | the page: runs `tree.sql` with DuckDB-Wasm and shows the doors |
| `advent/01.sql` … `24.sql` | a day each: the trick, an example, a challenge with an answer, and on even days a harder one |
| `advent/north-pole.sql` | the tables the examples and challenges query |
| `advent/north-pole.duckdb` | the same tables as a DuckDB file, for the page's download |
| `tree.sh`, `advent.sh` | the scene and the doors in a terminal |

Under "All doors" the page offers your answers so far as `advent-answers.sql`, a file that
`duckdb -init advent-answers.sql` runs as it is, and the tables as a DuckDB file. After a
change to `north-pole.sql`, make that file again:

    rm -f advent/north-pole.duckdb
    duckdb -c "ATTACH 'advent/north-pole.duckdb' AS north_pole (BLOCK_SIZE 16384); USE north_pole" \
           -c ".read advent/north-pole.sql"

MIT licence.
