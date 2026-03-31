#!/bin/bash
# MCP Gmail Sender Script (Mock)

TASK_FILE=$1

if [ -z "$TASK_FILE" ]; then
    echo "Usage: $0 <task_file>"
    exit 1
fi

# Simulate reading the task details
RECIPIENT=$(grep "recipient:" "$TASK_FILE" | cut -d':' -f2 | xargs)
SUBJECT=$(grep "subject:" "$TASK_FILE" | cut -d':' -f2 | xargs)
BODY=$(grep -A 100 "body:" "$TASK_FILE" | tail -n +2)

echo "Sending email to: $RECIPIENT"
echo "Subject: $SUBJECT"
echo "Body: $BODY"
echo "---"
echo "Email sent successfully (Simulated)."

# Log execution and move to Executed
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
echo "Executed at: $TIMESTAMP" >> "$TASK_FILE"
mv "$TASK_FILE" "MCP/Executed/"
