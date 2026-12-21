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

# HANDOFF (2026-12-21 03:30Z, before Josef's usage gap) — read this FIRST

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
