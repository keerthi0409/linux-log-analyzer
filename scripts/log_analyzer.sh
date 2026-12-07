#! /bin/bash

echo "Report Generated: $(date '+%d-%m-%Y %H:%M:%S')"

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if [ -f "$PROJECT_DIR/logs/application.log" ]; then
echo "LOG FILE EXISTS"
else
echo "LOG FILE IS MISSING"
exit 1
fi


error_count=$(grep -c 'ERROR' "$PROJECT_DIR/logs/application.log")
warning_count=$(grep -c 'WARNING' "$PROJECT_DIR/logs/application.log")

echo "===== APPLICATION LOG SUMMARY ====="

echo "TOTAL ERRORS: $error_count"
echo "TOTAL WARNINGS: $warning_count"
echo "===== ERROR FREQUENCY ============="

grep 'ERROR' "$PROJECT_DIR/logs/application.log" | awk -F' ' '{
for (i=4; i<=NF; i++) {
printf "%s ", $i }
printf "\n" }' | sort | uniq -c

echo "===== WARNING FREQUENCY ==========="

grep 'WARNING' "$PROJECT_DIR/logs/application.log" | awk -F' ' '{
for (i=4; i<=NF; i++) {
printf "%s ", $i }
printf "\n" }' | sort | uniq -c
