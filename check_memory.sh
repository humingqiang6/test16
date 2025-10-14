#!/bin/bash

# Script to check system memory usage and save the report to a file

# Generate a random filename for the report
REPORT_FILE="/workspace/memory_report_$(date +%s%N).txt"

# Get memory usage information using the 'free' command and save it to the report file
free -h > "$REPORT_FILE"

# Append additional memory details from /proc/meminfo to the report file
echo "" >> "$REPORT_FILE"
echo "Detailed Memory Information from /proc/meminfo:" >> "$REPORT_FILE"
cat /proc/meminfo >> "$REPORT_FILE"

echo "Memory usage report saved to: $REPORT_FILE"