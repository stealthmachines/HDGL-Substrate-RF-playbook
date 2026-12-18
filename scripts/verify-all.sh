#!/bin/sh
# verify-all.sh [OS repo dir] — build, then every gate ONE AT A TIME
# (parallel gates bend QEMU's wav timing). Exit 0 only if all pass.
cd "${1:-.}" || exit 1
make >/dev/null || { echo "build failed"; exit 1; }
rc=0
for g in tests/gate[0-9]*.sh; do
  log=build/$(basename "$g" .sh).log
  sh "$g" > "$log" 2>&1 || rc=1
  tail -n 1 "$log"
done
exit $rc
