#!/bin/zsh
LOG=/tmp/menuhang_monitor.log
echo "=== MONITOR START $(date '+%F %T') ===" >> "$LOG"
for i in $(seq 1 900); do
  FULL=$(date '+%F %T')
  WB=$(/usr/bin/lsappinfo list 2>&1 | grep -A9 '"WorkBuddy"' | grep -oE 'pid = [0-9]+' | head -1 | awk '{print $3}')
  SU=$(/usr/bin/pgrep -x SystemUIServer | head -1)
  WS=$(/usr/bin/pgrep -x WindowServer | head -1)
  line="$FULL"
  for tag_pid in "WB:$WB" "SUI:$SU" "WS:$WS"; do
    tag=${tag_pid%%:*}; pid=${tag_pid#*:}
    if [ -n "$pid" ]; then
      /usr/bin/sample "$pid" 0.4 1 -mayDie -file /tmp/mh_one.txt >/dev/null 2>&1
      RC=$?
      MACH=$(grep -c 'mach_msg' /tmp/mh_one.txt 2>/dev/null)
      FRONT=$(grep -A1 'Call graph' /tmp/mh_one.txt 2>/dev/null | tail -1 | sed 's/^ *[0-9]* //' | cut -c1-52)
      line="$line | $tag($pid) rc=$RC mach=$MACH $FRONT"
    else
      line="$line | $tag(none)"
    fi
  done
  echo "$line" >> "$LOG"
  sleep 4.5
done
echo "=== MONITOR END $(date '+%F %T') ===" >> "$LOG"
