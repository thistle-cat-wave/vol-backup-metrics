#!/usr/bin/env bash
set -euo pipefail
while IFS=, read -r vol dest; do
  [[ -z "$vol" || "$vol" == \#* ]] && continue
  t0=$(date +%s)
  docker run --rm -v "${vol}:/src:ro" -v "${dest}:/dst" alpine tar -czf "/dst/${vol}.tar.gz" -C /src .
  dt=$(( $(date +%s) - t0 ))
  printf 'docker_volume_backup_seconds{volume="%s"} %d
' "$vol" "$dt"
done