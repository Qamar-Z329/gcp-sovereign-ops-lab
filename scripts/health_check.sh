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
echo ""
echo "=== Network Interfaces, Routes & Listening Sockets ==="
ip -br addr 2>/dev/null || ifconfig -a 2>/dev/null || true
ip route 2>/dev/null || true
ss -tulpn 2>/dev/null || netstat -tulpn 2>/dev/null || true

echo ""
echo "=== DNS & Outbound Reachability Check ==="
if command -v dig >/dev/null 2>&1; then
  dig +short +time=2 +tries=1 metadata.google.internal || true
else
  getent hosts metadata.google.internal 2>/dev/null || echo "DNS lookup tool (dig/getent) not available"
fi

if command -v curl >/dev/null 2>&1; then
  curl -sS -m 3 -o /dev/null -w "HTTPS check (https://www.google.com) -> HTTP %{http_code} (total %{time_total}s)\n" https://www.google.com || echo "Outbound HTTPS check failed or blocked"
else
  echo "curl not installed"
fi