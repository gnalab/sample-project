# a file that isn't there ends with 1, and the files after it are still counted
file=$(mktemp)
printf 'one\n' >"$file"
status=0
output=$(./count-words missing "$file" 2>/dev/null) || status=$?
test "$status" = 1
test "$output" = "1 $file
1 total"
