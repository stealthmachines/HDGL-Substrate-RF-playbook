#!/bin/sh
# package.sh N OUTDIR [OS repo dir] — HDGL-Substrate-RF-gateN.zip (source at
# HEAD + build/ image, logs, sample wavs) and .bundle (HEAD + master, full
# history). Run verify-all.sh first so the logs are current.
n=$1; out=$2; cd "${3:-.}" || exit 1
[ -n "$n" ] && [ -d "$out" ] || { echo "usage: package.sh N OUTDIR [repo]"; exit 1; }
z=$out/HDGL-Substrate-RF-gate$n.zip
# versions never overwrite each other: a delivered name is never reused
for f in "$z" "$out/HDGL-Substrate-RF-gate$n.bundle"; do
  [ -e "$f" ] && { echo "  $f exists: pick a new version name"; exit 1; }
done
work=$(mktemp -d)
git archive --prefix=HDGL-Substrate-RF/ -o "$work/p.zip" HEAD || exit 1
mkdir -p "$work/HDGL-Substrate-RF/build"
make >/dev/null && cp build/hdgl_substrate_rf.img "$work/HDGL-Substrate-RF/build/"
for f in build/gate*.log build/rf_out.wav build/rf_frame.wav; do
  [ -f "$f" ] && cp "$f" "$work/HDGL-Substrate-RF/build/"
done
(cd "$work" && zip -q -9 p.zip HDGL-Substrate-RF/build/*) && cp "$work/p.zip" "$z"
git bundle create "$out/HDGL-Substrate-RF-gate$n.bundle" HEAD master
git bundle verify "$out/HDGL-Substrate-RF-gate$n.bundle" >/dev/null && echo "  $z + bundle ok"
