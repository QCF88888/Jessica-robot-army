#!/usr/bin/env bash
# JRA SSL weekly check (Jessica rule 2026-12-15)
# Rules: prefer free certificates; replacement deployed >= 7 days before expiry; weekly inspection.
# Because the check is weekly, anything with <= 14 days left is flagged ACTION.
set -u
SITES="wdeo.org.cn qcf.org.cn jjfit.tech neumanntech.space wishcode.ch"
WARN_DAYS=14
now=$(date +%s)
status=0
printf '%-24s | %-40s | %-17s | %5s | %-5s | %s\n' HOST ISSUER "EXPIRES (Zurich)" DAYS HTTP STATE
for base in $SITES; do
  for h in "$base" "www.$base"; do
    pem=$(echo | timeout 15 openssl s_client -servername "$h" -connect "$h:443" 2>/dev/null | openssl x509 2>/dev/null)
    if [ -z "$pem" ]; then
      printf '%-24s | %-40s | %-17s | %5s | %-5s | %s\n' "$h" "-" "-" "-" "-" "ERROR no certificate"; status=2; continue
    fi
    issuer=$(echo "$pem" | openssl x509 -noout -issuer | sed -n 's/.*O=\([^,]*\).*CN=\(.*\)$/\1 \/ \2/p')
    end=$(echo "$pem" | openssl x509 -noout -enddate | cut -d= -f2)
    zur=$(TZ=Europe/Zurich date -d "$end" '+%Y-%m-%d %H:%M')
    days=$(( ( $(date -d "$end" +%s) - now ) / 86400 ))
    if echo "$pem" | openssl x509 -noout -checkhost "$h" 2>/dev/null | grep -q 'does match'; then match=1; else match=0; fi
    code=$(curl -s -o /dev/null -m 20 -w '%{http_code}' "https://$h/")
    state=OK
    [ "$days" -le "$WARN_DAYS" ] && { state="ACTION renew (<=${WARN_DAYS}d)"; status=1; }
    [ "$match" -eq 0 ] && { state="ERROR name mismatch"; status=2; }
    [ "$days" -lt 0 ] && { state="ERROR expired"; status=2; }
    printf '%-24s | %-40s | %-17s | %5s | %-5s | %s\n' "$h" "$issuer" "$zur" "$days" "$code" "$state"
  done
done
exit $status
