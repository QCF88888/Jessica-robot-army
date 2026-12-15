#!/usr/bin/env bash
# JRA weekly domain expiry check (Jessica rule 2026-12-15)
# Remind 14 days before expiry; weekly cadence => flag <= 21 days.
# Exit: 0 OK, 1 any domain <=21 days or unknown date, 2 error.
set -u
DIR=$(cd "$(dirname "$0")" && pwd)
LEDGER="$DIR/domain_registry.md"
DOMAINS="wdeo.org.cn qcf.org.cn jjfit.tech neumanntech.space wishcode.ch"
WARN_DAYS=21
command -v curl >/dev/null && command -v python3 >/dev/null || { echo "ERROR: need curl and python3"; exit 2; }
[ -f "$LEDGER" ] || { echo "ERROR: ledger missing: $LEDGER"; exit 2; }
now=$(date +%s); status=0
printf '%-20s | %-10s | %-8s | %6s | %s\n' DOMAIN EXPIRES SOURCE DAYS STATE
for d in $DOMAINS; do
  exp=$(curl -fsL -m 20 "https://rdap.org/domain/$d" 2>/dev/null | python3 -c 'import sys,json
try:
  j=json.load(sys.stdin)
  print(next(e["eventDate"][:10] for e in j.get("events",[]) if e.get("eventAction")=="expiration"))
except Exception: pass' 2>/dev/null)
  src=RDAP
  if [ -z "$exp" ]; then
    src=ledger
    exp=$(awk -F'|' -v d="$d" '{g=$2; gsub(/ /,"",g); if (g==d) {x=$5; gsub(/ /,"",x); print x}}' "$LEDGER")
  fi
  if ! [[ "$exp" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
    printf '%-20s | %-10s | %-8s | %6s | %s\n' "$d" "-" "$src" "-" "UNKNOWN fill in ledger"; [ $status -lt 1 ] && status=1; continue
  fi
  days=$(( ( $(date -d "$exp" +%s) - now ) / 86400 ))
  state=OK
  if [ "$days" -lt 0 ]; then state="ERROR expired"; status=2
  elif [ "$days" -le "$WARN_DAYS" ]; then state="ACTION remind Jessica (<=$WARN_DAYS d)"; [ $status -lt 1 ] && status=1; fi
  printf '%-20s | %-10s | %-8s | %6s | %s\n' "$d" "$exp" "$src" "$days" "$state"
done
exit $status
