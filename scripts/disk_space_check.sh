#!/bin/bash

# ==========================================
# Disk Space Check Script
# Author: Ahad Khan
# Description:
# Checks disk usage and warns if any partition
# exceeds the specified threshold.
# ==========================================

THRESHOLD=80
STATUS=0

echo "========================================="
echo "        Disk Space Monitoring"
echo "========================================="

df -h --output=target,pcent | tail -n +2 | while read line
do
    PARTITION=$(echo $line | awk '{print $1}')
    USAGE=$(echo $line | awk '{print $2}' | tr -d '%')

    if [ "$USAGE" -ge "$THRESHOLD" ]; then
        echo "⚠️  WARNING: $PARTITION is ${USAGE}% full"
        STATUS=1
    else
        echo "✅ $PARTITION is ${USAGE}% full"
    fi
done

exit $STATUS
