#!/usr/bin/env bash
# A door of the Advent calendar, in the terminal: a DuckDB trick a day, with a challenge.
# The tricks are the files of advent/, the tables they query are advent/north-pole.sql.
#
#   ./advent.sh             today's door (from 1 to 24 December)
#   ./advent.sh 7           the door of 7 December: the trick, what it gives, the challenge
#   ./advent.sh 7 answer    an answer to that challenge, and what it gives
#   ./advent.sh list        the doors that are open so far (DAY=9 ./advent.sh list: as on the 9th)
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
if [ "$day" = list ]; then
    [ "$open" -gt 0 ] || { echo "The first door opens on 1 December."; exit 0; }
    for d in $(seq 1 "$open"); do
        printf '%2d December   %s\n' "$d" "$(head -1 "$dir/$(printf '%02d' "$d").sql" | sed 's/^-- //')"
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

# A file is the example, then a comment that starts with "Challenge", then an answer to it.
part="$(mktemp)"
trap 'rm -f "$part"' EXIT
run() { duckdb -init /dev/null -c ".read '$dir/north-pole.sql'" -f "$part"; }      # (~/.duckdbrc is not read)

echo "$day December"
echo
if [ "${2:-}" = answer ]; then
    sed -n '/^-- Challenge$/,$p' "$trick"
    echo
    sed '1,/^-- Challenge$/d' "$trick" | sed '1,/^$/d' > "$part"
    run
else
    sed '/^-- Challenge$/,$d' "$trick"
    sed '/^-- Challenge$/,$d' "$trick" > "$part"
    run
    echo
    sed -n '/^-- Challenge$/,/^$/p' "$trick"
    echo "To try it: duckdb -init advent/north-pole.sql      An answer: ./advent.sh $day answer"
fi
