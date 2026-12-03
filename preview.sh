#!/bin/bash
# Serve the site locally and open it in a new Chrome tab. Ctrl+C stops the server.

PORT=8001
cd "$(dirname "$0")" || exit 1

# Same as `python3 -m http.server`, but tells the browser not to cache pages.
python3 -c "
import http.server as h
end_headers = h.SimpleHTTPRequestHandler.end_headers
h.SimpleHTTPRequestHandler.end_headers = lambda self: (self.send_header('Cache-Control', 'no-store'), end_headers(self))
h.test(HandlerClass=h.SimpleHTTPRequestHandler, port=$PORT)
" &
SERVER_PID=$!
trap 'kill $SERVER_PID' EXIT

until curl -s -o /dev/null "http://localhost:$PORT"; do sleep 0.2; done
open -a "Google Chrome" "http://localhost:$PORT/?v=$(date +%s)"

wait $SERVER_PID
