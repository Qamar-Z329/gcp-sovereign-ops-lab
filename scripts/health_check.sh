#!/usr/bin/env bash
set -u

echo "=========================================="
echo " Sovereign VM Health & Triage Check"
echo " Hostname : $(hostname)"
echo " Date     : $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
echo " Uptime   : $(uptime -p 2>/dev/null || uptime)"
echo "=========================================="

echo -e "\n--- [1] CPU & Load Average ---"
top -b -n 1 | head -n 5
echo "Top CPU processes:"
ps aux --sort=-%cpu | head -n 6

echo -e "\n--- [2] Memory & Disk Usage ---"
free -h
echo ""
df -h --exclude-type=tmpfs --exclude-type=devtmpfs 2>/dev/null || df -h

echo -e "\n--- [3] Systemd & Recent Error Logs ---"
if command -v systemctl >/dev/null 2>&1; then
  systemctl --failed --no-pager || true
else
  echo "systemctl not available"
fi

if command -v journalctl >/dev/null 2>&1; then
  echo "Recent error logs (last 15):"
  journalctl -p err -n 15 --no-pager || true
fi

echo -e "\n--- [4] Network & Listening Sockets ---"
ip -brief addr 2>/dev/null || ip a
echo ""
if command -v ss >/dev/null 2>&1; then
  ss -tulnp 2>/dev/null || ss -tulpn
elif command -v netstat >/dev/null 2>&1; then
  netstat -tulnp
fi

echo -e "\n--- [5] DNS & Outbound Reachability Check ---"
if command -v dig >/dev/null 2>&1; then
  dig +short +time=2 +tries=1 google.com || echo "DNS lookup failed/blocked"
elif command -v getent >/dev/null 2>&1; then
  getent hosts google.com >/dev/null && echo "DNS resolution OK" || echo "DNS resolution failed"
fi

if command -v curl >/dev/null 2>&1; then
  curl -sI --max-time 3 https://www.google.com | head -n 1 || echo "HTTPS check skipped/restricted (expected in strict egress/private labs)"
fi

echo -e "\nDone."