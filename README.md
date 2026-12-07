# Linux Log Analyzer

Linux Log Analyzer is a shell scripting project designed to analyze application log files and generate a summary report.

It identifies the total number of ERROR and WARNING entries, extracts their messages, and calculates the frequency of each unique message. This helps identify recurring errors and warnings, making log monitoring and troubleshooting easier.

The project contains three main directories:

- **logs/** – Contains `application.log`, the input file containing application log entries.
- **scripts/** – Contains `log_analyzer.sh`, the shell script responsible for analyzing the logs and generating the summary.
- **reports/** – Stores the generated analysis report.

The report can be regenerated or appended to an existing report using shell output redirection.

## Technologies Used

- Oracle Linux 9
- Bash Shell Scripting
- Linux commands: grep, awk, sort, uniq, date
- Git and GitHub

## Features

- Counts total ERROR and WARNING entries.
- Extracts individual error and warning messages.
- Identifies frequently occurring messages.
- Generates a timestamped summary report.
- Validates whether the input log file exists.
- Supports report generation using output redirection.

## Project Setup and Execution

### 1. Clone the repository

```bash
git clone https://github.com/keerthi0409/linux-log-analyzer.git
```

### 2. Navigate to the project

```bash
cd linux-log-analyzer
```

### 3. Execute the script

```bash
bash scripts/log_analyzer.sh
```

### 4. Generate the report

```bash
bash scripts/log_analyzer.sh > reports/error_summary.txt
```

### 5. View the report

```bash
cat reports/error_summary.txt
```

## Sample Output

```text
Report Generated: 07-12-2026 22:03:02

===== APPLICATION LOG SUMMARY =====
TOTAL ERRORS: 4
TOTAL WARNINGS: 2

===== ERROR FREQUENCY =============
1 API request timeout
2 Database connection failed
1 Payment processing failed

===== WARNING FREQUENCY ===========
1 Disk usage reached 75%
1 Memory usage reached 80%
```
