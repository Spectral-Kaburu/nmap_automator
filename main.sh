#!/bin/bash
# MAIN LAUNCHER - Starts fast + deep threads

set -euo pipefail
# -e -> any command that exits with a non-zero, aborts script
# -u -> calls out undefined vars
# -o pipefail -> brings error if error from either pipe commands

IP=$1
if [ -z "$IP" ]; then
    echo "❌ Usage: ./main.sh <IP>"
    exit 1
fi

# Check if root user or not
if [ $(whoami) != "root" ]; then
    echo "Permission Denied: Are you root?"
    exit 1
fi

echo "🚀 Starting nmap automator for $IP"
mkdir -p -v "results/$IP"

# Create summary file
SUMMARY="results/$IP/summary.md"
cat > $SUMMARY << EOF
# Nmap Automator Summary: $IP
Updated: $(date)

EOF
echo

# Launch FAST track (30s) - FOREGROUND so you see it
echo "📡 THREAD 1: Fast track starting..."
./fast.sh $IP &
FAST_PID=$!

# Launch DEEP track (10min) - BACKGROUND 
echo "🔍 THREAD 2: Deep track starting (background)..."
./deep.sh $IP > deep.out 2>&1 & # 2>&1 -> print errors where output is going too
DEEP_PID=$!
echo

# Wait for fast to finish, then watch both folders
wait $FAST_PID
echo "✅ Fast track done. Waiting for deep..."

# Wait for deep to finish
wait $DEEP_PID
cat deep.out

echo "🎉 ALL DONE! Check results/$IP/"
