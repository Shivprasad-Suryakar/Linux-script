# FOR execution this process sh log_analyzer.sh sample_log.logi
#!/bin/bash

# --- Log Analyzer & Report Generator ---

LOG_FILE=$1
REPORT_FILE="daily_summary_$(date +%F).txt"
ARCHIVE_DIR="./processed_logs"

# 1. Input Validation
if [ -z "$LOG_FILE" ]; then
    echo "Usage: $0 <path_to_log_file>"
    exit 1
fi

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' not found!"
    exit 1
fi

echo "Analyzing $LOG_FILE... Please wait."

# 2. Data Extraction
TOTAL_LINES=$(wc -l < "$LOG_FILE")
ERROR_COUNT=$(grep -Ei "ERROR|Failed" "$LOG_FILE" | wc -l)

# 3. Generate the Summary Report
{
    echo "============================================"
    echo "       DAILY LOG ANALYSIS REPORT"
    echo "============================================"
    echo "Date of Analysis:  $(date)"
    echo "Log File Name:     $LOG_FILE"
    echo "Total Lines:       $TOTAL_LINES"
    echo "Total Errors:      $ERROR_COUNT"
    echo "--------------------------------------------"
    
    echo -e "\n[TOP 5 ERROR MESSAGES]"
    # grep errors -> remove timestamps/dates (optional) -> sort -> count unique
    grep -Ei "ERROR|Failed" "$LOG_FILE" | awk -F'] ' '{print $NF}' | sort | uniq -c | sort -rn | head -5
    
    echo -e "\n[CRITICAL EVENTS]"
    # grep -n shows line numbers
    grep -n "CRITICAL" "$LOG_FILE" || echo "No critical events found."

} > "$REPORT_FILE"

# 4. Print results to terminal
cat "$REPORT_FILE"

# 5. Optional Enhancement: Archive
if [ ! -d "$ARCHIVE_DIR" ]; then
    mkdir -p "$ARCHIVE_DIR"
fi

mv "$LOG_FILE" "$ARCHIVE_DIR/"
echo -e "\nAnalysis complete. Report saved to: $REPORT_FILE"
echo "Log file moved to: $ARCHIVE_DIR"
