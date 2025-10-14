#!/bin/bash

# Script to check system memory usage and save the report to a file with a random name.

# Generate a random filename for the report
REPORT_FILE="/workspace/memory_report_$(date +%s)_$$.txt"

# Get memory usage information using the 'free' command and save it to the report file
free -h > "$REPORT_FILE"

# Append additional memory information from /proc/meminfo
echo -e "\nDetailed Memory Info from /proc/meminfo:\n" >> "$REPORT_FILE"
cat /proc/meminfo >> "$REPORT_FILE"

# Inform the user where the report was saved
echo "Memory usage report saved to: $REPORT_FILE"

# Optionally, display the first few lines of the generated report
echo -e "\nFirst 10 lines of the report:"
head -n 10 "$REPORT_FILE"
