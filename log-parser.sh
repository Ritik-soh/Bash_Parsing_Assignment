LOG_FILE="${1:-./logfile.log}"
OUTPUT_FILE="results.txt"

[ ! -f "$LOG_FILE" ] && echo "Log file not found" && exit 1

{
  echo "The request which took the longest time:\n"

  longest_time=$(grep "Completed.*in" "$LOG_FILE" \
    | sed -E 's/.*in ([0-9]+)ms.*/\1/' \
    | sort -n | tail -1)

  grep -B1 "in ${longest_time}ms" "$LOG_FILE" \
    | grep -E "Started|Completed"

  echo "\nUnique endpoints:\n"

  grep Started "$LOG_FILE" \
    | sed -E 's/.*Started ([A-Z]+) \"([^"?]*).*/\1 \2/' \
    | sort | uniq -c | sort -nr
} | tee "$OUTPUT_FILE"

echo "\nResults saved to $OUTPUT_FILE"
