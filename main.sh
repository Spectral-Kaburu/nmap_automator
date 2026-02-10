#!/bin/bash
# MAIN LAUNCHER - Starts fast + deep threads

IP=$1
if [ -z "$IP" ]; then
    echo "❌ Usage: ./main.sh <IP>"
    exit 1
fi

echo "🚀 Starting nmap automator for $IP"
mkdir -p "results/$IP"

# Launch FAST track (30s) - FOREGROUND so you see it
echo "📡 THREAD 1: Fast track starting..."
./fast_track.sh $IP &
FAST_PID=$!

# Launch DEEP track (10min) - BACKGROUND 
echo "🔍 THREAD 2: Deep track starting (background)..."
./deep_track.sh $IP &
DEEP_PID=$!

# Wait for fast to finish, then watch both folders
wait $FAST_PID
echo "✅ Fast track done. Waiting for deep..."

# Start file watcher for notifications
./watcher.sh $IP &
WATCH_PID=$!

# Wait for deep to finish
wait $DEEP_PID
kill $WATCH_PID 2>/dev/null

echo "🎉 ALL DONE! Check results/$IP/"
