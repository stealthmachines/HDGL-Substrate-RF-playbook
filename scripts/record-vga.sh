#!/bin/bash
# record-vga.sh IMG OUT.mp4 "line1" "line2" ...  — boot IMG in QEMU, type the
# lines on the emulated PC keyboard (QEMU monitor sendkey), grab the VGA text
# console 5x a second (monitor screendump), encode with ffmpeg. Shell only.
# Env: QEMU_EXTRA (extra qemu args, e.g. sound card), WAIT (boot secs, 8).
img=$1; out=$2; shift 2
d=$(mktemp -d); M=$d/mon.sock
mon() { echo "$1" | nc -U -q0 "$M" >/dev/null 2>&1; }
key() {
  local c="$1" k
  case "$c" in
    [a-z0-9]) k=$c;; [A-Z]) k="shift-${c,,}";;
    ' ') k=spc;; '+') k=shift-equal;; '=') k=equal;; '*') k=shift-8;; ',') k=comma;;
    '-') k=minus;; '.') k=dot;; '/') k=slash;; '(') k=shift-9;; ')') k=shift-0;;
    '"') k=shift-apostrophe;; "'") k=apostrophe;; ':') k=shift-semicolon;; ';') k=semicolon;;
    *) return;;
  esac
  mon "sendkey $k"; sleep 0.07
}
cp "$img" "$d/disk.img"
qemu-system-x86_64 -drive file="$d/disk.img",format=raw,if=ide -m 256 -display none -serial none \
  -monitor unix:"$M",server,nowait -no-reboot $QEMU_EXTRA >"$d/qemu.log" 2>&1 &
qp=$!; sleep 0.3; mkdir "$d/f"
( n=0; while kill -0 $qp 2>/dev/null; do mon "screendump $d/f/$(printf %05d $n).ppm"; n=$((n+1)); sleep 0.2; done ) & cp=$!
sleep "${WAIT:-8}"
for ln in "$@"; do
  for ((i=0;i<${#ln};i++)); do key "${ln:i:1}"; done
  mon "sendkey ret"; sleep 3
done
kill $cp; sleep 0.5; mon quit; wait $qp 2>/dev/null
ffmpeg -loglevel error -y -framerate 5 -i "$d/f/%05d.ppm" -vf "scale=1440:800:flags=neighbor" \
  -pix_fmt yuv420p -c:v libx264 -r 25 "$out" && echo "  $out"
