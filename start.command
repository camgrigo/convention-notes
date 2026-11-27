#!/bin/zsh
# Serves the app on localhost (needed for microphone access) and opens it in Chrome.
cd "$(dirname "$0")"
PORT=8734
(sleep 1; open -a "Google Chrome" "http://localhost:$PORT/") &
exec python3 -m http.server $PORT --bind 127.0.0.1
