# Workflow: the gate loop

The OS was built in gates. Each gate adds layers, and is only "done" when its
gate script passes AND every earlier gate still passes.

## 0. Setup (once per machine)

    apt-get install nasm qemu-system-x86 gcc python3 zip git
    git clone HDGL-Substrate-RF.bundle HDGL-Substrate-RF   # or from GitHub
    # reference sources, for comparison tests:
    git clone https://github.com/stealthmachines/ZCHG-hole     # Gate 4 delta_ref
    git clone https://github.com/stealthmachines/HDGL-SQL      # store module
    git clone https://github.com/stealthmachines/hdgl_router64 # boot chain (v0.4)

The container used so far loses `/tmp` on restart: keep the repo where it
survives, or re-clone from the latest bundle.

## 1. Gather and map
- Read his design message, then every source it names. Write the
  layer → file → symbol table into the OS repo's `docs/LAYER_MAP.md`
  **before** writing code: what comes from where, what is new, what is
  missing (say so plainly, e.g. "ladder_mod.py exists nowhere").
- Import sources **as given** in their own commit, unchanged, so later diffs
  show exactly what was fixed.

## 2. Port one layer (weigh it against MODUS_OPERANDI.md first)
- One layer = one `.asm` under `layerN_*/`, included by
  `layer3_lattice/substrate.asm`. Three builds from the same file:
  STANDALONE, LINKED (hosted ELF, `ld` only, stdin shell) and METAL (flat
  payload at 0x60000).
- Integer / fixed point (Q30, angles as u32 turns), no FPU/SSE in the
  payload. Derive constants at init (`fx_init`), don't paste tables.
- Keep the original C next to it as the spec when there is one.

## 3. Prove it against the original
- Write a host reference test (`tests/*_ref.c`) that links the **original**
  C and the asm (via a tiny wrapper .asm exporting C-ABI functions) and
  compares byte for byte / tick for tick. A difference is a bug in the port
  until shown otherwise; if the original has a bug (32-bit sum wrap, carry),
  fix it in the port, leave the original alone, and say so in LAYER_MAP.
- Then the hosted shell: `printf 'cmd\n' | build/substrate_linked`.

## 4. Prove it on metal
- `tests/qemu_drive.py IMG LOG "line" ... -- <qemu args>` boots the image,
  types lines over COM1, logs the transcript. Uses `-snapshot` unless
  `QD_PERSIST=1`.
- Run several hardware profiles (i440FX/Q35, 128 MB/3 GB, HDA/AC'97,
  48k/44.1k). Anything audible goes to a wav and is checked on the host
  (`wavcheck.py`, `wavdemod.py`) independently of the guest.

## 5. Gate script
- `tests/gateN.sh`: one `ok`/`FAIL` line per claim, ends `== Gate N: P
  passed, F failed`, exit status = pass/fail. `make gateN` runs it.
- Rerun ALL gates, one at a time (`scripts/verify-all.sh`).

## 6. Show it
- Record the VGA console session (LESSONS: "Showing Josef a QEMU run") and
  attach the video; on real hardware, film the monitor/TV.

## 7. Commit, package, report
- `scripts/commit-as-josef.sh "message"`.
- `scripts/package.sh N` → `HDGL-Substrate-RF-gateN.zip` (source + image +
  logs + sample wav) and `.bundle` (HEAD + master, full history).
- Update README (commands, gates table) and LAYER_MAP (files, memory, disk).
- Report: outcome first, then numbers, then "plainly" notes, then the exact
  commands from RELEASE.md.
