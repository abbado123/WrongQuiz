#!/bin/bash
DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8082
IP=$(ipconfig getifaddr en0 2>/dev/null)
if [ -z "$IP" ]; then
    IP=$(ifconfig | grep 'inet ' | grep -v 127.0.0.1 | awk '{print $2}' | head -1)
fi
echo "╔══════════════════════════════════════╗"
echo "║           ❌  错题集                  ║"
echo "║   实习考核 · 55题 · iPhone版         ║"
echo "╠══════════════════════════════════════╣"
echo "║  📱 iPhone 打开:                     ║"
echo "║  👉 http://${IP}:${PORT}              ║"
echo "║  ⌨️  按 Ctrl+C 停止服务器            ║"
echo "╚══════════════════════════════════════╝"
cd "$DIR"
python3 -m http.server $PORT --bind 0.0.0.0 2>/dev/null
