#!/bin/bash
# MCP LinkedIn Poster Script (Mock)

TASK_FILE=$1

if [ -z "$TASK_FILE" ]; then
    echo "Usage: $0 <task_file>"
    exit 1
fi

# Simulate reading the task details
CONTENT=$(grep -A 100 "content:" "$TASK_FILE" | tail -n +2)

echo "Posting to LinkedIn..."
echo "Content: $CONTENT"
echo "---"
echo "Post successful (Simulated)."

# Log execution and move to Executed
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
echo "Executed at: $TIMESTAMP" >> "$TASK_FILE"
mv "$TASK_FILE" "MCP/Executed/"
