#!/usr/bin/env bash
# A door of the Advent calendar, in the terminal: a DuckDB trick a day, with a challenge
# (and on every second day a harder one). The tricks are the files of advent/, the tables
# they query are advent/north-pole.sql.
#
#   ./advent.sh             today's door (from 1 to 24 December)
#   ./advent.sh 8           the door of 8 December: the trick, what it gives, the challenges
#   ./advent.sh 8 answer    an answer to that challenge, and what it gives (from the 9th on)
#   ./advent.sh 8 harder    an answer to the harder challenge (from the 9th on)
#   ./advent.sh list        the doors that are open so far (DAY=9 ./advent.sh list: as on the 9th)
#   ./advent.sh tables      the tables the challenges are about, with their columns
#
# To try a challenge yourself: duckdb -init advent/north-pole.sql

set -u
dir="$(cd "$(dirname "$0")" && pwd)/advent"
command -v duckdb >/dev/null || { echo "advent.sh: duckdb is not on the PATH" >&2; exit 1; }
export DUCKDB_AGENT_MODE=0                      # (started by a coding agent, DuckDB 2 would write for the agent)

# How many doors are open: none in November, all after the 24th (as tree.sql has it).
month="$(date +%m)"; today="$(date +%-d)"
if [ -n "${DAY:-}" ]; then month=12; today="$DAY"; fi
if [ "$month" = 12 ]; then open=$(( today < 24 ? today : 24 )); elif [ "$month" = 11 ]; then open=0; else open=24; fi

day="${1:-}"
if [ "$day" = tables ]; then
    duckdb -init /dev/null -c ".read '$dir/north-pole.sql'" \
        -c "SELECT table_name AS \"table\", string_agg(column_name, ', ' ORDER BY column_index) AS columns
            FROM duckdb_columns() WHERE NOT internal GROUP BY table_name, table_oid ORDER BY table_oid"
    exit 0
fi
if [ "$day" = list ]; then
    [ "$open" -gt 0 ] || { echo "The first door opens on 1 December."; exit 0; }
    for d in $(seq 1 "$open"); do
        file="$dir/$(printf '%02d' "$d").sql"
        printf '%2d December   %s%s\n' "$d" "$(head -1 "$file" | sed 's/^-- //')" "$(grep -q '^-- Harder challenge$' "$file" && echo '   (with a harder challenge)')"
    done
    exit 0
fi
if [ -z "$day" ]; then
    if [ "$month" != 12 ] || [ "$today" -gt 24 ]; then
        echo "The calendar runs from 1 to 24 December. A door by its number: ./advent.sh 7, all of them: ./advent.sh list"
        exit 0
    fi
    day="$today"
fi
case "$day" in ''|*[!0-9]*) echo "advent.sh: a day is a number from 1 to 24" >&2; exit 1 ;; esac
trick="$dir/$(printf '%02d' "$day").sql"
[ -f "$trick" ] || { echo "advent.sh: there is no door $day (1 to 24)" >&2; exit 1; }

# A file is the example, then a comment that starts with "Challenge" and an answer to it,
# and on some days the same again under "Harder challenge". Part 0, 1 and 2 of the file:
part() { awk -v want="$1" '/^-- (Challenge|Harder challenge)$/ { n++ } n == want' "$trick"; }
sql="$(mktemp)"
trap 'rm -f "$sql"' EXIT
run() { duckdb -init /dev/null -c ".read '$dir/north-pole.sql'" -f "$sql"; }       # (~/.duckdbrc is not read)

# An answer can be shown from the day after its door opens, as on the page.
locked() { [ "$month" = 12 ] && [ "$today" -le 24 ] && [ "$day" -ge "$today" ]; }

echo "$day December"
echo
case "${2:-}" in
    answer|harder)
        which=1; [ "$2" = harder ] && which=2
        [ -n "$(part "$which")" ] || { echo "Door $day has no harder challenge: every second day has one."; exit 0; }
        if locked; then echo "The answers to door $day can be shown from $(( day + 1 )) December."; exit 0; fi
        part "$which"
        echo
        part "$which" | sed '1,/^$/d' > "$sql"
        run
        ;;
    '')
        part 0
        part 0 > "$sql"
        run
        echo
        part 1 | sed -n '1,/^$/p'
        hint="An answer: ./advent.sh $day answer"
        if [ -n "$(part 2)" ]; then
            part 2 | sed -n '1,/^$/p'
            hint="Answers: ./advent.sh $day answer, ./advent.sh $day harder"
        fi
        if locked; then hint="The answers: from $(( day + 1 )) December"; fi
        echo "The tables: ./advent.sh tables      To try: duckdb -init advent/north-pole.sql      $hint"
        ;;
    *)
        echo "advent.sh: after the day comes answer or harder" >&2; exit 1 ;;
esac
