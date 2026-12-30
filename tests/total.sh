# several files are followed by the sum of their words
file=$(mktemp)
printf 'one two\n' >"$file"
test "$(./count-words "$file" "$file" | tail -n 1)" = "4 total"
