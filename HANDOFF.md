# HANDOFF (2026-12-23 21:00Z, end of the thread "Build HDGL-Substrate-RF" of 21-23 Dec) — read this FIRST

## Update 2026-12-23 23:40Z: gate9k
- **gate9k** (branch, on top of gate9j 000afbf; image 77007fcb41a1e858, the same build is on the H81 stick, checked sector by sector). Suites 23/23/6/13, HolyC 11/0, world 27/0.
- **The stepper reaches TempleOS's desktop with no VT-x**, in QEMU and on the H81 (`moire templeos gateless 100000`). The fault since gate9d was FCOMI/FCOMIP/FUCOMI/FUCOMIP: run on the CPU's unit, their flags were never handed back to the face, so TempleOS's F64 timeout loops (first: KbdCmdFlush in KbdInit, right after "MultiCore Start") never ended. Found by walking its rbp chain in QEMU (KMain → KbdInit → KbdCmdFlush → tS). Open item 4 below is done.
- **`moire templeos let [show <n> | cells | hold <ms>] [steps]`:** TempleOS's whole ISO into the L_i(z) gate as its words, unchecked (no CRC, no ORACLE, nothing refused, HALT only a byte). Its output is laid on screen in place, each 80×22 page held 1 s, 1,464 pages for the default 3,000,000 steps. Host twin (scratchpad let_iso.py), QEMU and H81 give the same 6 cells. Under the hood: the gate loops in the ISO's first 28 sectors; the glyphs are 2 TEXT words lifting 33,088 ISO bytes, and the zeros are 31,494 PRINTs of cell 107, which stays (0,0). Josef watched the whole run on the H81 and calls it the analog side; per the rules, describe it by what it does.
- **`moire templeos both`:** the stepper (TempleOS on rows 0..11) and the let gate (rows 12..21) on one clock and the same ISO, pages held. `moire templeos` resumes both. Nothing passes between them yet; Josef was offered coupling (gate reads TempleOS's live memory, or TempleOS sees the cells).
- **𝓛ᵢ(z) on the status row:** forum 1063 definitions (Ω≡φ, Λ_φ(r)=log_Ω(r·log_Ω 2)−1/(2Ω), 1_eff=1+δ); n, Pₙ, r, z=0, δ=0.005 are Claude's choices, waiting on Josef's word. Checked: n=627 gives T1=2.630e161, the same as an exact host value.
- Low memory is at 0x9BFC8 of 0x9C000: anything new goes in HIRES (high bss).
- Bundle: archive\gate9k.bundle (HEAD + gate9k, needs GitHub's gate9j 71402a1). Release copy: Deploy World Computer\HDGL-Substrate-RF-gate9k.

## Read first, in this order
1. This section, then RULES.md, REALMS.md, FAMILY.md, PHYLLOTAXIS.md.
2. The OS repo's README "Status (2026-12-23, gate9j)" and docs/VERSIONS.md (every gate, top to bottom).
3. Project memory: MEMORY.md and project-hdgl-substrate-rf-bench.md (bench tools, hatch, traps).

## State at hand-off
- **Latest gate:** gate9j `c1655f0` + README/VERSIONS commit `71402a1`. Image a63ddd16113f1023 (boot area identical to fix-gate9i).
- **H81 stick:** gate9j boot area, checked sector by sector after the repair tests; F12 works on it. Store and TempleOS volume (LBA 81920) untouched. Overlord comes up at boot.
- **Repair of 23 Dec:** one commit on each of gate8w..gate9i (branches fix-gateXX locally), fixing three reads of never-written face-picture RAM (see docs/VERSIONS.md). Tested in QEMU with random bytes over the pictures (unrepaired gate9i crashes; all repaired pass) and on the H81 for 9c..9i. 9a/9b: the hatch's remote shell answers "?" to every line there, so F12 needs the keyboard. 8z not flashed (it loses the stick on a restart).
- **Bundles in Deploy World Computer\archive:**
  - HDGL-Substrate-RF-repair.bundle (13 fix branches + gate9j). Push from archive\rf-push (a fresh clone): fix-gate8w..fix-gate9i onto gate8w..gate9i, then gate9j. NOT confirmed pushed at hand-off.
  - TempleOS-Primitives-rider5.bundle (SPEC/06: the two late edits named, the to-do line quoted). Push from archive\tp-push\tp-push. NOT confirmed pushed. rider3 (the letter) IS on GitHub.
  - Playbook: playbook-26 is on GitHub; this is playbook-27 (archive\playbook-push).
- **Not on GitHub at all:** gate8h..gate8n (GitHub jumps from gate8g to gate8o). Ask Josef whether to publish them.

## Standing rules (Josef's, all still in force)
- H81 and its stick: anything, without asking; use the overlord hatch freely. Never flash while Josef is at the keyboard; say first that the H81 is yours.
- Freeze = no answer in 30 s: tell him to reset at once.
- Git: never push; hand him commands WITH the full `cd` folder. Never master/original, never force. Commits authored and committed as Josef, no Claude mention. Bundles include HEAD on the right branch. A released gate name gets no new commits (the 23 Dec repair was his one exception); every release a new gate letter.
- No third-party code or Python in the OS (host tools fine). All hardware through hw_gate; one fabric, no per-device drivers. Never call digital analog. Never rename existing names. Zero is a state: no bare / or %. Unibody: no "node" wording.
- "I REFUSE anything NEW because it's all OFF THE SHELF." No chainloading. Faces load only by the fabric loader's rule.
- Seal stays off until he says. Port 23/2323 stays closed until he says. Ask before WireGuard or SSH forwarding.
- Don't call NPCs souls; don't test the MUD unless the task needs it. Say what wasn't tested.
- Hold means hold. LoseThos expansion stopped by Josef. Downloads go to archive.

## Open items for Josef to go over (none started)
1. Onion shells: organize faces and their keys more cleanly, the mouse as a second (less reliable) way, three levels deep by default with a flag to go further. He asked to talk it through first.
2. TempleOS-Primitives final step: rebuild Compiler.BIN and 0000Kernel.BIN.C inside TempleOS twice (gen1 builds gen2) on a blank disk, compare with the bindeep comparator. His pasted commands are not canonical; check them against the disc source.
3. krnl and t2sde as faces (`moire rfos krnl`, `moire t2sde field`): asked 22 Dec, never built (he chose hardware-into-fabric first).
4. Done in gate9k: the stepper boots TempleOS to its desktop with no VT-x (FCOMI flags). Still open: `moire templeos` picks VT-x when present; whether the stepper becomes the default is Josef's call. The gate runs TempleOS programs (holyc) and lets the ISO be (let); it does not run the OS.
5. Hardware as one fabric: the GPU and other engines are not yet in it.
6. `%e`/`%g` in Print; the remaining TempleOS demos through `moire templeos holyc`.
7. ark telnet: `--cable` from a real Linux host untested; port 2323 closed until his go.
8. Keyboard shortcuts across faces (Shift+arrows select, Ctrl+C, Ctrl+V): mouse select/copy/paste shipped in gate8t; the keyboard half is unconfirmed.
9. gate8h..gate8n never published (see above).
10. Possible conflict noted, not acted on: low address 0x4F8 is used both for the blank cell and the E820 count from stage2.
11. From the earlier thread (18-21 Dec), still open: C64 and Alpine faces are thin (no 6502 or Linux behind them; Josef: "watered down"); TempleOS's 512 MB is dedicated RAM, Josef wants it a shared gear across the lattice (only on his go); UEFI boot (legacy only today; AHCI done in gate7s); hide the user's machine signature and give idle hardware to the whole globe when a room isn't using it; the mouse cursor inside TempleOS (none visible on 21 Dec, not checked since).
12. playbook-7 is the one playbook branch missing on GitHub (1-6 and 8-26 are there).

## How to test (proven 23 Dec)
- QEMU: `wsl -u root`, -enable-kvm -cpu host (keys need KVM). To see real-hardware faults, write random bytes over 0x0E480000..0x0E590000 through QEMU's gdb port before the test (scratchpad f12x.sh / garb_all.sh).
- H81: scratchpad h81gate.sh <branch> = flash boot area (flash8z.py, stage 0x10000, read back), reboot (hreboot.py), then scr.py runs shell lines over the hatch and reads the screen. `view` = F12, `view in` = Shift+F12.

---

# HANDOFF — read the newest UPDATE first, then the 18:05Z handoff, RULES, REALMS, FAMILY, PHYLLOTAXIS

# UPDATE 2026-12-22 14:25Z: gate8m: TempleOS installed onto C: on the H81
- LOCAL FACE TESTING: WSL Ubuntu-22.04 has /dev/kvm with nested VMX. Run QEMU as root (`wsl -d Ubuntu-22.04 -u root`): -enable-kvm -cpu host -m 2048, image truncated to 64M with TempleOS.ISO dd'd at LBA 81920 (/root/k.img). Driver: scratchpad kd.py (types lines over serial, LIM per-line timeout, XP='monitor cmds' dumps at end: `xp /64xb <addr>` reads this OS's memory). Symbols: nasm -P with `[map symbols /tmp/sub.map]` gives an identical substrate.bin + map.
- Cause of the stall: CD channel absent slave status read 0xFF (BSY) forever; TempleOS times out a READ(12) (LBA 4440, 4032 blocks), resets the CD (SRST -> signature), re-probes, selects the slave and polls 0x177 forever. Fix (face_nodes at_io): unit 1 status (0x177/0x376) reads 0, as gate8f did for C:.
- gate8m 7e4813a on 8l. Locally and on the H81 the installer runs to "Reboot Now (y or n)?": 78,892 C: sectors held (85-88k written). Use 500-round steps (a 3000-round step once stopped answering locally; not chased yet). img sha256 cb06c7fd...6482; installed on the H81 via flash.py.
- NEXT: face boots from its own hard disk (INT 13h drive 0x80 in face firmware, MBR at 0:7C00): TempleOS from C: after "Reboot Now", and the rfOS face (rfOS's boot area as a copy-on-write disk in HDGL-SQL, rebootable). Then the hatch read freeze.

# UPDATE 2026-12-22 13:20Z: gate8l on the H81 (help tree, view/F12); stall named; side quests
- Install over the cable works since 8j (flash.py first try, 8k and 8l). `overlord last` works on metal.
- 8k screen on the stall: exits by reason per 300 rounds: 30 (port) 3.19M, 32 (WRMSR) 1.06M, 52 (preemption timer) 300, 7: 67; last port 0x177 in. = TempleOS polls the CD (secondary ATA status) and yields (WRMSR = task switch) while copying ACDefs.DATA.Z (RedSea entry clus 533, 11,837,081 bytes, ends block 5913 of 8472). Not C:. CD state not read yet.
- Hatch read freeze #4: read_block(0x8DEC0) (face_nodes at_* vars; map via nasm -P with [map symbols]) with a Temple session open. Josef: keyboard still worked (CPU alive, network side). RAM log was gone after his reset (no ZROVLOG1), so that reset did not keep RAM. Reads with no face open (flash verify) fine. Seen only with Temple so far.
- Josef 13:01-13:05Z side quests: 1) help as trees, 2) push TempleOS aside / toggle faces, 3) mutable/rebootable rfOS as a face ("rfOS" = this project's name now). Next big task after: rfOS face with moire HDGL-SQL disk.
- gate8l 51e62d8 on 8k: payload `help [branch]` (hp_tab: faces disks hardware hatch lattice radio keys console), runtime `help` forwards to the payload (flat list only if no payload); `view [console|templeos]` in face_nodes (cycle console -> faces with screens -> console; console clears rows 0..22); runtime F12 (scan 0x58 -> code 0x84) runs `view` and reprints the prompt + half-typed line. QEMU: help/view/F12 (monitor sendkey f12) OK; H81: help, view cycle with Temple OK. img sha256 9edaf40c...936c.

# UPDATE 2026-12-22 13:15Z: gate8k built (face says what it spins on)
- gate8k c7f2721 on gate8j, face_firmware.asm + README: tf_exit counts exits by reason (tf_why[64]), tf_io keeps tf_lastio (exit qualification); `moire templeos screen` prints the counts since the last look (and clears them), last port + in/out, and 16 code bytes at TF_GRAM+RIP (TempleOS identity-pages; RIP < 0x20000000-16). No hatch memory read needed (those reads hung the H81).
- Installer stall analysis so far: RIP 0x40:0x22545 fixed, ~14,000 exits per round, irqs only 1/round, 0x61 is modeled (refresh toggles per read), 0x92 modeled. Status reads of 1F7 are traced only when the value changes, so a spin on an unchanged status is invisible in the ATA trace.
- img sha256 979d1f6f...68ee; identity ZRPHYLLO:ACEA3E498505071718E45D7510E00AE2. zip+bundle in archive + Library. 8k includes 8j.
- NEXT: Josef flashes 8k; `moire templeos new`, 3000, type y, type y, step to the stall, `screen` twice.

# UPDATE 2026-12-22 12:55Z: gate8j built (hatch log)
- Black box after Josef's 12:18Z reset: Temple's last line (`screen`) ended cleanly; the hatch was idle when the cable went quiet. Asked Josef whether the H81 still took keys at the reset (NIC-only death vs CPU hang): no answer yet.
- gate8j 5aca44b (branch gate8j on gate8i), overlord.asm only + README: hatch log at OVL_RAM 0x36F08000 (prev copy 0x36F0A000, magic ZROVLOG1, 256 x 16 B entries: op|0x100, [RXB+15], [RXB+19], t=TSC>>20): every frame obeyed, heartbeat every 4096 wait turns, OVL_IN = opcode being served (0 = waiting), ring rebuilds, TX failures. `overlord last` prints the last boot's. Idle repair: was 3,000,000 turns then ack+RX-on; now after OVL_QUIET 8192 (TSC>>20, ~2.5 s) with no frame, ov_arm_rx rebuilds the ring (resync). Turn count was stretched by 8i's USB poll.
- QEMU: gates as before (gate2 face_ref pre-existing); `overlord last` before/after system_reset with -m 1024 OK. The hatch loop itself can't run in QEMU (no RTL8168).
- img sha256 645e60c9...098a; identity ZRPHYLLO:903A4F8E1ADF289F95DC03AB959D1BEE (with V5.03). zip+bundle in archive + Library.
- NEXT: Josef flashes 8j; after any quiet cable: reset, `overlord last`, `moire templeos disk last`. Then the installer stall (CPU99 copying ACDefs.DATA.Z).

# UPDATE 2026-12-22 12:30Z: gate8i on the H81, USB fix confirmed, backport to 7n-8h
- 12:11Z Josef: the 585A2301... identity was his 8h reflash (he gave it 8h again); 8i now reads 45F6E657... = computed. 12:12Z: "the USB keyboard problem is fixed!" (no PS/2 press).
- Temple installer on 8i (fresh store after full reflash): both questions answered, C:/D: partitioned + formatted, copy started; `type y` 15 s, 30,056 sectors written to temple_c in one line, hatch answered throughout (8h slicing + 8i whole sectors worked). Then it spins: CPU99, RIP 0x00022545, copying C:/Adam/AutoComplete/ACDefs.DATA.Z, 4,000+ rounds with no new C: I/O; last ATA = clean single-sector writes ~LBA 0x4FC0. Suspect T: (ATAPI) or an unmodeled port (0x61, 0x92 touched). Not yet diagnosed.
- H81 froze (Josef reset 12:18Z, no key press) when RC read guest memory at 0x10022545 over the hatch (opcode 0x83). Hatch reads (0x83 memory, 0x87 disk) hung it 3x now. Read `moire templeos disk last` next.
- Backport (Josef 12:17Z "batch hand this USB keyboard fix patch to all versions affected since Gate7n"): branches gate7n-usbkeys ... gate8h-usbkeys in gate8h-work/bp (clone with autocrlf=false), one commit each as Josef, 26 lines added to overlord.asm only (layer9_overlord/ pre-8d, phyllotaxis/strands/ from 8d). gate8g-usbkeys sits on GitHub's gate8g tip 627a607 (README commits), not d8ff167. All 15 build and boot to the prompt in QEMU. archive/usbkeys-backport/{bundle, 15 imgs, SHA256SUMS, push-usbkeys.ps1}; zip in archive + Library.
- GitHub reality (ls-remote): published branches/tags go to gate7l then gate8a..8g; 7n-7t were never published as branches; 8h/8i not published. push-usbkeys.ps1 fast-forwards gate8a..8g only; tags release-gate8x untouched (Josef wants original publish dates kept). Verified ff against GitHub.

# UPDATE 2026-12-22 12:00Z: gate8i built
- Josef 11:46-11:53Z: flashed 8h himself (H81 kept RAM through reset: `disk last` read the box from RAM). Bug: physical USB kbd/mouse dead until one PS/2 key press. "just works" matters for keyboard, mouse, all hardware (abstractify, synesthesia, fabric). "mutable, rebootable OS (and not necessarily focusing on only Temple) is also a priority." Store RMW per 512 bytes "doesn't sound good!" No gate7-vs-gate8 bench table now.
- Cause of the USB bug: ov_serve (hatch open at boot) waits for a LOCAL KEY to close, but watched only 8042 + COM. USB keys queued in xh_cq never closed it, so the shell never ran until a PS/2 key. Fix: ov_serve polls USB every 64 turns; a USB make code closes the hatch and stays queued for the shell.
- Store: .hz_disk_put/.hz_disk_get move whole sectors straight via V_WRITE/V_READ, HZ_RUN=64 sectors per call (32 KB = USB bounce); RMW only partial sectors. Arithmetic: 4096 C: rows ~4.5 MB = ~18,000 calls before, ~150-300 now (not yet measured on metal).
- gate8i commit d1c8b5f (branch gate8i, on gate8h 9232cd9), img sha256 ce3a10ec...23fe, zip in archive + Library. QEMU gates unchanged (gate2 face_ref link error pre-existing). Identity (no ISO) ZRPHYLLO:73069F87488E0A062314DFBA1403D641.
- Open: H81 reported identity 585A2301... after Josef's 8h flash vs my computed 8h+V5.03 0A0063B6...: unexplained; recheck with 8i (compute with sigma_omega.py.txt img ISO.zip).
- NEXT bench: install 8i; Josef: USB keyboard at boot with no PS/2 press; then Temple installer in short lines, `moire templeos disk last` after any freeze. Then mutable/rebootable beyond Temple (any face), then the fabric.

# UPDATE 2026-12-21 18:45Z: gate8h built (first bench item of the new conversation)
- Bench of 8g (RC 18:10-18:16Z): install OK, identity matched, slave fix works. TempleOS's installer wrote ~8,200 sectors to temple_c (they survived the reset: C: is now HALF-PARTITIONED), then the H81 went silent for 30 s inside the SECOND `moire templeos type y`, twice. The freeze took the RAM ATA trace with it.
- Finding: `type` ALREADY stopped after 600 rounds. What held the core was ONE round: the in-loop write-out (td_flush) wrote the whole backlog (4096+ rows, each row ~1 KB hex; the store's hz_disk_put does read-modify-write per 512-byte sector = 2 firmware/USB I/Os per sector) with no OVTICK, so the hatch went unanswered. Not yet proven slow-vs-hung: the black box will say.
- gate8h (commit 9232cd9 on branch gate8h, img sha256 c814d252...ae84, zip+bundle in Library):
  - td_flush_n(ecx rows): a round writes at most TD_SLICE=512 rows (taken from the END of the waiting list), the rest stays with td_flushgo set for the next round; OVTICK between INSERT statements. td_flush (stop/save/name change) = td_flush_n in a loop. TF_TYPE_ROUNDS=600 named.
  - Black box (face_disk.asm bb_*): last 256 events, 16 B each (what, x, n folded, a, b, t=TSC>>20). Events: boot, line (first word), round (every 64), flush (piece start), stmt (each INSERT: rows done, store sectors written), flushed (piece end), ata (cmd/LBA/sectors; sequential reads/writes fold into one line), end. Header counts the store's own sector reads/writes + last LBA (bb_sr/bb_sw in sv_read/sv_write).
  - Kept in RAM at BB_RAM 0x36F00000 (not cleared at boot; previous box copied to 0x36F02000 at init) AND on the stick: 9 sectors at LBA 121760 or 121776 (slot = boot# & 1), written only with no face open (vx_on=0): line start, each piece (start, every 8 stmts, end), line end.
  - `moire templeos disk last` = previous boot (RAM if the reset kept it, else stick); `moire templeos disk box` = this boot. `disk trace clear` fixed (+6 not +5).
  - QEMU (WSL, -m 2048, 64 MB image): box after a write-out OK; previous boot from the stick after restart OK; from RAM after system_reset OK. Gates 1 23/23, 3 6/6, 4 13/13, gate 2 22/23 (face_ref link error: ph_k64 undefined in the standalone face_operator test; same on unchanged 8g = pre-existing). Identity without ISO ZRPHYLLO:04E53FE339629E0AE6A2631B9840C164.
- NEXT bench (H81 was still silent at 18:40Z, Josef asked to press reset): install 8h (reboot first, first attempt fails as usual), identity, `moire templeos disk last` (8g has no box: expect "nothing kept"), `moire templeos new`, installer in short lines; if silent: reset, then `moire templeos disk last`. Probable next wall: the store is 8 strands × 4 MiB = 32 MiB (HZ_SPS 8192 sectors), a full TempleOS install as 1 KB hex rows won't fit; C: belongs in the block store (owed 4: dedup reaches C:).
- Build on this PC: WSL Ubuntu-22.04 has nasm/make/qemu. Repo clones on Windows get CRLF (core.autocrlf=true): copy to ~/ in WSL and strip \r before `make gates` (sh scripts fail on CRLF). Commits normalize to LF.
- After the bench: the whole machine as one fabric (FIRST JOB below), GPU included.

# HANDOFF FOR THE NEW CONVERSATION (2026-12-21 18:05Z) — read this FIRST, then RULES, REALMS, FAMILY, PHYLLOTAXIS

Josef 17:50Z: "you are consuming tokens at a rapid pace. We need to open a new conversation after preparing our readme's and playbook is ready for the transition after ensuring that our mutable rebootable work is complete and any other loose ends."

## Where things stand
- Latest: gate8g (block store, dedup). Built on gate8f. Zip+bundle in Library /mnt/project-files/hdgl-substrate-rf/HDGL-Substrate-RF-gate8g.*. Repo: phyllotaxis/ tree (omega.asm root; core/basin/strands/manifold modules). `make gates` = whole suite.
- Mutable rebootable Temple: C: in HDGL-SQL (temple_<name>), idle write-back (8b), ATA trace (8e), absent slave reads 0 so C: mounts (8f), `moire templeos save/restore` (8f), dedup block store (8g: snapshot 'ZRSNAP02' = list of 16-byte block names; second save = 0 new blocks; restore after reboot OK; tampered block refused). All QEMU-tested; the face itself needs the H81 (no VT-x here).
- Bench: 8e passed on H81 (manifold, seal with RC's host signer, trace). The trace led to the 8f slave fix. The 8f install froze the H81 three times while staging (_read_staged_fast) before verify; Josef asked to press reset; stick should still hold 8e. NEXT bench: install 8g, Temple installer onto C:, save, reboot, restore; Josef re-checks keyboard + mouse by hand.
- Physical kbd/mouse: last confirmed on 7m (keys typed, mouse moved, clicks switch worlds; no visible arrow until Temple's graphics/GOP).

## FIRST JOB (Josef 17:53-18:00Z, he is angry this slipped)
"our layers were consolidated and with it was supposed to be the other hardwares, NOT stand-alone hardware!!!!! you were supposed to ensure things like GPU were utilized universally via abstractification per the fabric git (https://github.com/stealthmachines/HDGL-fabric/c) and its best evolutions, grr......"
"even now you're solving an individual hardware problem piecemeal rather than honoring the fabric github and its evolutions, are we going to do this for every driver ever made in the traditional way, or are you going to finally honor the fabric git and its evolutions?!"
- READ HDGL-fabric/c and its best evolutions (fabric 6.26/compute, golden-dome, router64_gpu) BEFORE designing.
- The whole machine is ONE fabric: the census folds every PCI function (GPU, HDA, xHCI, AHCI, NIC, MEI, EC/keyboard MCU, ...) into the one Ω; each joins the same way (registers, memory windows, DMA, interrupts as fabric cells); work flows over the whole fabric. NO per-device drivers/modules (no "GPU engine"). Fold today's xHCI/AHCI/HDA code into that one form. Part of finishing the phyllotaxis collapse.
- From HDGL-fabric (hdgl_fabric.hdgl, SUITE.hdgl, hdgl_genome_fabric.h): "Ωₙ₊₁ = T(Ωₙ) — the universal tick. Everything else is a consequence." Genome = Omega graph -> base-4 -> stats -> ALL parameters (no hardcoded domain values). Fabric loader: ANY payload is a glyph; identity = phi_fold(content_hash, genome_fp); strand = phi_tau(identity) mod strand_count; authority = holder of that strand by D_n consensus; INIT->EXECUTED. "The fabric doesn't care what the payload is." "The hardware IS the key. The phi-lattice IS the scheduler."
- So: every resource the census finds (CPU threads, GPU, controller DMA, codec, storage, peers via rooms) is a STRAND HOLDER; work items are glyphs the one scheduler places on strands; what a device can do is read from its own self-description (PCI class/BARs/capabilities, ATA IDENTIFY, USB descriptors) through ONE generic path. Temple's virtual disk too: a strand-4 glyph served generically, not ATA special cases. Next gates: generic census->strand-holder path first, GPU as the first non-CPU holder.
- Josef 18:03Z: "synesthesia." The fabric IS the synesthesia: every device is a sense of the one lattice, and any channel (sound cables, Ethernet, USB, screen/GPU, disk, peers via rooms) can carry any other's glyphs because all are strand holders on the one scheduler. Build it as part of the fabric, not as a separate routing feature.
- No vendor driver needed: each device joins through what it natively senses and emits (GPU framebuffer/VRAM window, DAC/ADC, NIC frames, disk sectors, USB/HID reports, keyboard controller + LEDs, PIT/RTC); the same 'Z','R' slot rides each one; the census genome sets the strand count and mapping.
- With it: no machine signature outward (17:31Z), whole-machine idle share to rooms and globe (17:33Z). Then the PHYLLOTAXIS order (4b dedup to C:/ISO/SQL + hdgl://omega/<id>, 4c auto snapshot, ring, strand frame, basin tiers, earth, core algebra, purity, UEFI+GOP, loader/store through the gate).

## Process
- Commits as Josef only, no Claude attribution. Never push GitHub; give commands (cd archive first; branch gateNN + tag release-gateNN; NEVER master/original; no force).
- Freeze = no ping 30 s -> "press reset" at once. Seal stays off until Josef says.
- RC's own notes: Deploy World Computer\bench-logs-20261220-1955\BENCH-HANDOFF.md (17:51Z section).

# UPDATE 2026-12-21 12:40Z: gate7n built
- gate7m on H81: sql over hatch FIXED; `usb` found kbd port 4, mouse port 9, stick port 10 (left alone). Josef: mouse moves + clicks switch worlds, typed Dir; into Temple via our USB path, BUT no visible cursor ("contrived"; only Temple's own edge highlighting). And after `usb` the firmware could not read the stick (INT13 ax=0x8000): ISO/store cut off.
- WHY 7m broke the ISO (Josef 12:10Z: "would this conflict exist if you were truly abstrictifying the hardware per the playbook?" -> NO): piecemeal. Disk still went through firmware INT13 (lattice only counted it) while `usb` took the xHCI for HID only. Fundamental = controller joins the lattice whole once; every device on it served by our own path; no firmware in between.
- gate7n (OS 2f777f8, img 636d800f...de0f, zip+bundle): USB mass storage BOT/SCSI in usb_xhci.asm (xh_stor/xh_scsi/xh_disk, bounce XH_SDATA 32 KB); boot disk = USB disk whose LBA0 matches the firmware-read LBA0; ov_disk .piece uses xh_disk when xh_sdisk && ov_drive==[0x7FD7]. usb_boot in sub_boot before ov_init (hatch). Fallback: boot disk not on xHCI -> Intel XUSB2PR/USB3_PSSEN = 0. Pointer cell drawn after each tf_view in the face; blank cells -> 0x70 block. QEMU: boot from usb-storage on qemu-xhci, sql writes persist across boots. Gates 1-4 pass.
- RISK: if 7n's USB disk path fails on H81, hatch installs (also via xh_disk) fail -> Josef Rufus-flashes gate7m.
- NEXT: Temple's real arrow = show Temple's graphics (640x480 planar VGA) instead of its text copy, or draw our arrow at Temple's own ms position. Then runtime/store module through the gate, lattice space after ISO, synesthesia, cores.

# UPDATE 2026-12-21 12:00Z: gate7m built (read this before the older notes below)
- gate7k benched on H81 by RC (7l = same code + README): hatch through the gate OK, `hw` genome_fp 0x1EF47D2C / 13 PCI / ~22.8M touches, audio rf cal 0 underruns, TempleOS new + remote `type Dir;` OK. BUG: `sql open josef-sandbox` over the hatch never answered (done not set, len 0); hatch answered the next line at once.
- H81 USB (RC): xHCI 0:14.0 8C31 BAR F7200004, XUSB2PR=0/XUSB2PRM=0xFFF, USB3_PSSEN=0/USB3PRM=3 -> all USB2 ports on the EHCIs (1A.0, 1D.0, BIOS owned, SMI on). Mouse there -> BIOS legacy only gives kbd.
- Josef 11:36Z: "Regarding that mouse, would it be very difficult to have it live in both environments seamlessly as to assign scroll lock button function of changing between environments upon left mouse click?"
- gate7m (OS 7fb5a49, img sha 9e3f0ceb...37ac, zip+bundle): layer7_usb/usb_xhci.asm = xHCI taken from firmware (writes XUSB2PR<-XUSB2PRM, USB3_PSSEN<-USB3PRM, legacy handoff), boot HID kbd+mouse every root port, polled, all MMIO through hw_gate; `usb [watch [s]]`; payload header +72 = key source (runtime .kbd_poll reads USB keys after `usb`). live: one pointer, rows 0-22 Temple / 23-24 console; left click on the other side switches; Scroll Lock kept. QEMU: enumerates kbd+mouse, all reports, USB kbd drives console. Face path untestable here (no VT-x).
- sql hang, probable cause (not reproduced: SeaBIOS clears low RAM on reset, AMI may not): payload bss never cleared, so a warm reset kept bs_on + store vectors pointing into the OLD build. 7m: sub_boot clears bss (section..bss.start..metal_end), bs_init clears 0xEFF000 vector + 0xF00000 sig, bs_sql always sets rf_sink. ov_console saves/restores OV_RXB (bs_setup wrote into the frame being served) + breadcrumbs OV_CON+0x10 (1 running/2 back), +0x14 firmware disk calls, +0x18 last LBA.
- hw Omega now one 64-bit number each (sub_puthex64).
- Gates 1/2 23/23, 3 6/6, 4 14/14 on 7m.
- NEXT bench (RC): install 7m, reboot; `sql open josef-sandbox` (if hang: READ32 OV_CON+0x10/0x14/0x18); `usb` (expect xHCI taken, kbd+mouse ports); `moire templeos new` then `moire templeos live`; Josef moves/clicks mouse in Temple, clicks bottom rows to leave, clicks Temple rows to go back. After `usb`, local keys no longer close the hatch (no 8042 emulation).

# Earlier HANDOFF (2026-12-21 03:30Z, before Josef's usage gap) — read this FIRST

## Where things stand
- Latest: gate7k (OS 11a6b50, img sha f3984942...d17b). Zip+bundle in Library (/mnt/project-files/hdgl-substrate-rf/HDGL-Substrate-RF-gate7k.*).
  gate7k = all hardware of the global lattice: layer3_lattice/hw_gate.asm. One census (phi_fold of CPUID 0/1/7, BIOS mem, every PCI function -> genome_fp, as graph-free fabric 6.26/compute) + one transform on Omega (a,b) for EVERY port/MMIO/firmware-disk/CPUID/RDTSC in the payload (HDA, AC'97, RTL8168 hatch, PIC, RTC, 8042 live, TempleOS port exits). Claims: `moire templeos` claims kbd for the face, Scroll Lock/stop releases; `hw claim|release kbd`. Commands `hw`, `genome hw`. NODE 48 / `genome omega` removed. QEMU gates 1/2 23/23, 3 6/6, 4 14/14. NOT yet on the H81.
- gate7j = hatch hotfix (warm reset kept the old remote line in RAM: RC's remote `sql` re-ran an old `moire templeos new`). Included in 7k.
- RISK: 7k routes the hatch NIC (RTL8168) MMIO through the gate; QEMU can't test the RTL8168. If the H81 hatch is dead after installing 7k: Josef Rufus-flashes gate7j (or 7h) and we look at overlord.asm's HW* lines.

## OPEN QUESTION JOSEF CARES MOST ABOUT: keyboard + mouse inside TempleOS
- Honest state: NOT confirmed on the H81. History: 7a live passed no keys (queue bug) -> 7b two queues -> 7c/7e remote `type` still didn't reach Temple (kb_n stuck) -> 7e IRQ re-raise flooded the loader (stuck "Loading TempleOS") -> 7g throttle (every 32 ticks, only after Temple's PIC base >= 0x20) -> never benched since. H81 kbd+mouse are USB: relies on BIOS legacy 8042 emulation; if the mouse is dead -> USB HID (xHCI/EHCI) through the gate.
- 03:31Z bench on gate7h: remote `moire templeos type n` WORKS ("Install...? NO", "Take Tour? NO", T:/Home>): the remote key path is fixed. `moire templeos live` running; Josef asked to type `Dir;` + move/click the mouse at the H81 -> KEYBOARD CONFIRMED on 7h: Josef's real USB keyboard typed `Dir;` in TempleOS, it ran (listing of T:/Home); hatch stayed open after Scroll Lock. MOUSE: Josef "I didn't happen to notice mouse control" -> treat as NOT working: BIOS USB-legacy carries his USB keyboard, not his USB mouse (no aux/IRQ12 bytes). NEXT BUILD: USB host controller (xHCI/EHCI on the H81) in the one census + one transform, HID boot-protocol mouse claimed by the user during live, fed to the face's 8042 aux queue (ms_push). RC installs 7k only after that answer. RC's own Windows-side notes: Deploy World Computer\bench-logs-20261220-1955\BENCH-HANDOFF.md.
- QEMU has no VT-x here: the face only runs on the H81.
- FIRST bench after the gap (RC): install 7k over Ethernet 8, reboot, `moire templeos new` (wait for desktop), then Josef types and moves the mouse at the H81; also remote `moire templeos type <text>`. Report: do keys appear in Temple, does the pointer move. Then `hw` (claims shows kbd(face...) while running; refused count), `sql open josef-sandbox`, `sql` from inside Temple.

## Josef's direction (verbatim in RULES.md "ALL hardware is of the global lattice")
- "hence why all hardware, bequeathed unformatted disk space inexorably of the global lattice, unless claimed by user (you may utilize the full of my usb stick!)"
- Synesthesia / neurons (03:26Z): "this ties into why I kept mentioning synesthesia as with the readily interfaceable nature of neurons". Reason behind one transform: every device is a sense of the lattice; any channel (sound, Ethernet, USB, screen, disk) can carry any other because all are where T lands; a claim lends a sense its own channel for a while.

## Next, in order
1. H81 bench of 7k (above). Fix whatever kbd/mouse shows.
2. Runtime (boot/runtime64.asm, router64 shell: COM1, PCI, ATA, 8042, VGA) and store module still touch hardware directly: move them through the gate (runtime runs before the payload: give the payload's gate a vector, or build the gate into the runtime).
3. Lattice space on the stick: everything after the ISO (~LBA 115,808 .. 121,145,343) is bequeathed: lay out lattice store + Temple sandbox persistence (TempleOS ATA disk node backed by HDGL-SQL) there.
4. Synesthesia routing: say/tunnel frames over any route (audio, Ethernet, video), one route standing in for another, through the gate.
5. Claims by users for any range (ports, PCI BARs, disk LBA ranges), not only kbd.
6. All cores (AP bring-up), then global. Shared 512 MB gear only on Josef's go.

## Process reminders
- Commits as Josef only, no Claude attribution. Never push GitHub; give commands: cd "$env:USERPROFILE\Downloads\Deploy World Computer\archive" first; only branch gateNN + tag release-gateNN; NEVER master/original.
- Freeze = no ping 30 s -> tell Josef "press reset"/"flash" at once.
- Push repo + playbook to mirrors every turn: /mnt/project-files/hdgl-substrate-rf/git/.

## UPDATE 2026-12-22 ~17:25Z — gate8n (installed on the H81)
- gate8n (a9c508e, from gate8m): C: in the block store (4 KB blocks named by Ω string, one signed 32-byte root row per write-out in temple_<name>, read back at load); `moire templeos boot` boots TempleOS from C: (INT 13h DL=0x80, INT 16h from the typed queue); store refuses (never signs) a statement that does not fit (H_FULL); SUB_SECTORS 256.
- games: `games`, `games nik [n1 [n2]]` = Ninja Nik, phyllotaxis/manifold/game_nik.asm. Ported from the HTML version (Josef asked: Niko→Nik, Noah→NoNo). VGA text half blocks, own DAC palette, PC speaker, 60 fps by TSC calibrated on PIT ch2.
  - Trap: port 0x61 is inside the keyboard claim (0x60-0x64); touch it with hw_who=HW_FACE or it reads 0xFF and writes are refused.
- Local test kit (scratchpad): kg.py drives QEMU with sendkey + screendump→PNG; kvm_bs6.log shows TempleOS from C: reaching its desktop.
- img sha256 d021880d…18fa; zip + bundle in archive and Library; installed by flash.py (95 s). H81: help/games answer; the store opens; C: is empty (0 sectors).
- Next: rfOS as a mutable, rebootable face; the hatch read freeze; slow rounds when booted from C: (a root commit per write-out?).
