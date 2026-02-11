#!/bin/bash
# FAST TRACK: Top 1000 ports, services, quick exploits

set -euo pipefail

IP=$1
FAST_DIR="results/$IP/fast"
mkdir -p -v $FAST_DIR

echo "[FAST] Scanning top 1000 ports (30s)..."
echo "[COMMAND] nmap -p 1-1000 --top-ports 1000 -sS -sV -T4 -oN $FAST_DIR/scan.txt $IP"
echo
# QUICK SCAN: Top 1000 ports, SYN, service version
nmap -p 1-1000 --top-ports 1000 -sS -sV -T4 \
    -oN $FAST_DIR/scan.txt $IP

echo
echo "[FAST] Extracting exploitable ports..."
python3 extraction.py $FAST_DIR/scan.txt $FAST_DIR/exploitable.md $IP "fast"

./summary.sh $IP "fast" &

echo "[FAST] Querying AI for exploits..."
python3 query_gen.py $FAST_DIR/exploitable.md $FAST_DIR "fast" $IP

echo "[FAST] ✅ Complete! Check $FAST_DIR/"
