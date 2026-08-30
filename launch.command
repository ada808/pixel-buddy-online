#!/bin/bash
# Pixel Buddy Online — serves the app locally and opens it.
# Served rather than opened as a file because Safari refuses localStorage on
# file:// URLs, which would mean projects silently never saving.
cd "$(dirname "$0")" || exit 1

PORT=8780
while lsof -i :$PORT >/dev/null 2>&1; do PORT=$((PORT+1)); done

python3 - "$PORT" <<'PY' &
import http.server, socketserver, sys
class H(http.server.SimpleHTTPRequestHandler):
    def guess_type(self, path):
        t = super().guess_type(path)
        return t + "; charset=utf-8" if t and t.startswith("text/") else t
    def log_message(self, *a): pass
socketserver.TCPServer.allow_reuse_address = True
with socketserver.TCPServer(("127.0.0.1", int(sys.argv[1])), H) as s:
    s.serve_forever()
PY
SERVER=$!
sleep 1
open "http://127.0.0.1:$PORT/index.html"

echo ""
echo "  Pixel Buddy Online is running at http://127.0.0.1:$PORT"
echo "  Your projects are saved in the browser at that address."
echo ""
echo "  Close this window when you're finished drawing."
echo ""
trap 'kill $SERVER 2>/dev/null' EXIT
wait $SERVER
