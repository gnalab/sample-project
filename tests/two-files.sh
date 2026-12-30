# two files give a line each, in the order given, before the sum
first=$(mktemp)
second=$(mktemp)
printf 'one\n' >"$first"
printf 'one two\n' >"$second"
test "$(./count-words "$first" "$second")" = "1 $first
2 $second
3 total"
