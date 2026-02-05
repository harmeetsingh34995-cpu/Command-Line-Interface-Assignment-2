#!/bin/bash
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

log_file="$1"


if [ ! -f "$log_file" ]; then
    echo "Error: The file does not exist."
    exit 1
fi

if [ ! -r "$log_file" ]; then
    echo "Error: The provided file is not readable."
    exit 1
fi


date_str=$(date +"%Y-%m-%d")
report="logsummary_${date_str}.txt"

total=$(wc -l < "$log_file")


info_count=$(grep -c " INFO " "$log_file")
warning_count=$(grep -c " WARNING " "$log_file")
error_count=$(grep -c " ERROR " "$log_file")

last_error=$(grep " ERROR " "$log_file" | tail -n 1)

if [ -z "$last_error" ]; then
    last_error="No ERROR messages found."
fi

{
    echo "Log Summary Report"
    echo "---"
    echo "Log file           : $log_file"
    echo "Report date        : $date_str"
    echo
    echo "Total log entries  : $total"
    echo "INFO messages      : $info_count"
    echo "WARNING messages   : $warning_count"
    echo "ERROR messages     : $error_count"
    echo
    echo "Most Recent ERROR:"
    echo "$last_error"
} > "$report"
cat "$report"
echo "Report generated: $report"
