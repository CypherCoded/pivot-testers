#!/usr/bin/env bash
# Pivot QA: cut, slow or restore the app's server connection for the simulator (it uses the Mac's network).
#   bash scripts/ios/network.sh off    the app's server (Supabase) unreachable, like no signal
#   bash scripts/ios/network.sh slow   ~128 kbit/s with 600 ms extra latency to the server
#   bash scripts/ios/network.sh on     back to normal
# Only the app's own backend is touched, so screenshots and the agent keep working.
set -uo pipefail
APP=$(find app -maxdepth 2 -name '*.app' -type d | head -1)
HOST=$(/usr/libexec/PlistBuddy -c 'Print :SupabaseHost' "$APP/Info.plist" 2>/dev/null)
[ -n "$HOST" ] || { echo "network.sh: no SupabaseHost in the app; nothing to change"; exit 0; }
IPS=$(dig +short A "$HOST" @8.8.8.8 | grep -E '^[0-9.]+$' | tr '\n' ',' | sed 's/,$//')
clear_rules() {
  sudo sed -i '' "/# pivot-net$/d" /etc/hosts
  sudo pfctl -a com.apple/pivotnet -F all >/dev/null 2>&1 || true
  sudo dnctl -q flush >/dev/null 2>&1 || true
}
case "${1:-}" in
  off)
    clear_rules
    printf '0.0.0.0 %s # pivot-net\n:: %s # pivot-net\n' "$HOST" "$HOST" | sudo tee -a /etc/hosts >/dev/null
    [ -n "$IPS" ] && echo "block drop out quick proto { tcp udp } to { $IPS }" | sudo pfctl -a com.apple/pivotnet -f - 2>/dev/null
    echo "server $HOST is now unreachable (offline)";;
  slow)
    clear_rules
    sudo dnctl pipe 1 config bw 128Kbit/s delay 600 >/dev/null 2>&1
    [ -n "$IPS" ] && printf 'dummynet out quick proto tcp to { %s } pipe 1\ndummynet in quick proto tcp from { %s } pipe 1\n' "$IPS" "$IPS" \
      | sudo pfctl -a com.apple/pivotnet -f - 2>/dev/null
    echo "server $HOST is now slow (128 kbit/s, +600 ms)";;
  on)
    clear_rules
    echo "server $HOST is reachable again";;
  *) echo "usage: network.sh off|slow|on"; exit 2;;
esac
sudo pfctl -E >/dev/null 2>&1 || true
sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder 2>/dev/null || true
