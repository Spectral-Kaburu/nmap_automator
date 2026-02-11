#!/bin/bash
# SUMMARY: final report

set -euo pipefail

IP=$1
TRACK=$2
BASE_DIR="results/$IP"
SUMMARY="results/$IP/summary.md"

echo "[SUMMARY] Writing summary report of exploits from track: ${TRACK^^}, in $BASE_DIR/summary.md"

awk '/EXPLOITABLE PORTS/ {flag=1} flag' $BASE_DIR/$TRACK/exploitable.md >> $SUMMARY
echo >> $SUMMARY

COUNT=$(awk '/EXPLOITABLE PORTS/ {flag=1} flag' $BASE_DIR/$TRACK/exploitable.md | wc -l)

COUNT=$((COUNT-1))

notify-send "🎉 ${TRACK^^} TRACK SCAN COMPLETE" \
    "$COUNT exploits found for $IP by $TRACK track\nSee: $BASE_DIR/summary.md"
