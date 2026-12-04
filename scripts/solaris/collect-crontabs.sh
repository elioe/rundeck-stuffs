#!/bin/sh
# Collects every crontab on a Linux or Solaris host into /tmp/Cron_<hostname>.
# Each file is preceded by "%%<host>" and "%<file>" marker lines, so the
# output of many hosts can be concatenated and split again later.
# Run as root (crontab spools are not world-readable).
HOST=$(hostname)
OUT="/tmp/Cron_$HOST"
: > "$OUT"

for dir in /var/spool/cron/crontabs /var/spool/cron /etc/cron.d; do
  [ -d "$dir" ] || continue
  for f in "$dir"/*; do
    [ -f "$f" ] || continue
    echo "%%$HOST" >> "$OUT"
    echo "%$f" >> "$OUT"
    cat "$f" >> "$OUT"
  done
done

if [ -f /etc/crontab ]; then
  echo "%%$HOST" >> "$OUT"
  echo "%/etc/crontab" >> "$OUT"
  cat /etc/crontab >> "$OUT"
fi

echo "Written: $OUT"
