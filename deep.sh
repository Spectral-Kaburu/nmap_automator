#!/bin/bash
# DEEP TRACK: ALL 65k ports + scripts (10+min)

set -euo pipefail

IP=$1
DEEP_DIR="results/$IP/deep"
mkdir -p -v $DEEP_DIR

echo "[DEEP] Full port scan starting (10+min)..."
echo "[COMMAND] nmap -p- -sS -sV -sC -T3 -oN $DEEP_DIR/scan.txt $IP"
echo
# FULL SCAN: All ports, SYN, service version, scripts, no OS (slow)
nmap -p- -sS -sV -sC -T3 \
    -oN $DEEP_DIR/scan.txt $IP

echo "[DEEP] Extracting NEW exploitable ports..."
python3 extraction.py $DEEP_DIR/scan.txt $DEEP_DIR/exploitable.md $IP "deep"

./summary.sh $IP "deep" &

echo "[DEEP] Querying AI for exploits..."
python3 query_gen.py $DEEP_DIR/exploitable.md $DEEP_DIR "deep" $IP

echo "[DEEP] ✅ Complete!"


# exploitable.txt is called before it is actually made, unless there's a checker in the *.py