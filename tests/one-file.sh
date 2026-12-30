# the words of one file, with its name behind the number
file=$(mktemp)
printf 'one two\nthree\n' >"$file"
test "$(./count-words "$file")" = "3 $file"
