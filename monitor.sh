#!/bin/bash

# 1. Define the correct file paths using your actual username 'ezekiel'
LOG_FILE="/home/ezekiel/Development/projects/aiops_mastering_program/lab/logs/java_app.log"
REPORT_FILE="/home/ezekiel/Development/projects/aiops_mastering_program/lab/reports/report_$(date +%Y%m%d_%H%M).txt"

# 2. Write the header to the report file
echo "=== Report Generated on: $(date) ===" > "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 3. Count the errors and append the result to the report
echo -n "Total errors: " >> "$REPORT_FILE"
awk '/ERROR/ {count++} END {print count+0}' "$LOG_FILE" >> "$REPORT_FILE"

# Optional: Print a message to your terminal so you know it worked
echo "Report successfully generated at: $REPORT_FILE"
