# Backlog and state (update every turn)

## State, 2026-12-20
- OS versions delivered: gate1..gate5e, gate6a (gate6a's `temple` hand-off
  rejected by Josef; removed in the next version).
- H81 bare metal: boots from USB (Rufus), VGA + PS/2 console, Intel HDA
  (ALC662) plays with 0 underruns; own ring check bit-exact (SNR 120 dB).
- Real cable H81 → Windows: signal arrives (clips at 84 %); QEMU-on-Windows
  guest got it ~40 dB down; no frame decoded there yet.
- `rf send n line [mic]`: one machine plays + records itself (QEMU proven;
  H81 untested).
- Store: HDGL-SQL needs a legacy IDE disk; on the USB-booted H81 nothing is
  stored.
- gate6b: Overlord hatch in the OS (layer9_overlord). Josef flashes it once
  with Rufus, then updates with remote_control.py install_image_to_disk
  (STAGE_BUF_ADDR = 0x10000). Unsealed so far.
- gate6b on H81 (2026-12-20): hatch opened at boot, ping() got no reply (Windows saw
  no frame from the H81 at all; Ethernet 8 link up 100 Mbps). gate6c (e8511cc):
  keyboard drain + key-press-only close, idle RX refresh, no-snoop off + clflush,
  on-screen frame/link report. gate6c on H81: RX works (frame 1 = Windows IPv4) then deaf.
  gate6d: 8-descriptor RX ring, IMR 0, ISR ack. Next: his gate6d boot + ping.
- 2026-12-20 gate6d on H81 WORKS: ping, PCI, BIOS disk params (64 GB stick, drive 0x80),
  remote shell (`audio`, `rf cal`, `rf send 1`), install over Ethernet 1 MB in 4 s + full
  verify + remote reboot, hatch back 30 s later. No more Rufus. Josef handed Ethernet 8 and
  both stereo cables to Claude ("YOU DRIVE"). Windows is driven by the Remote Control
  session; its in-memory fix: open AsyncSniffer BEFORE sendp in _send_and_wait and
  _read_block_pipelined (the hatch replies within the same millisecond). First cable run:
  H81 green -> Windows pink bursts arrive but CLIP at 0 dB; decode pending.

## TempleOS true face: chosen mechanism (2026-12-20; REVISED same day after Josef's hardware-agnostic reminder: VT-x is only one backend of face_step, see FACES.md)
- The substrate stays VMX root on the ONE core; TempleOS's original, unmodified code
  runs in VMX non-root (unrestricted guest + EPT); the VMX preemption timer returns
  the core to the substrate every lattice tick; the substrate steps its lattice, then
  VMRESUMEs. The face never owns the machine; no hand-off, no mailbox, not "beside".
- Face I/O via exits the substrate answers: its disk = ISO/RedSea image held as a
  deduplicated substrate resource (USB stick via our BIOS thunk / HDGL-SQL), private
  session writes kept apart (immutable public face + private session layer); its
  sound = our HDA/modem (port of ring + modem into HolyC as its comm).
- Step 1 DONE gate6f: `vmx` probe. QEMU TCG has no VMX; test on the H81 only
  (Bochs with VMX could be a local test bed later). Hang risk: a VMX bug needs a
  local reset, the hatch can't recover a hung core.
- gate6f also: capture watchdog (QEMU dsound 2nd listen hang).

## face_step built (gate6g, 2026-12-20)
- layer6_face/face_step.asm: contract + portable stepper (real-mode subset) + demo
  face; layer6_face/vmx_face.asm: VT-x backend. `moire [ticks] [vmx]`.
- Stepper proven in QEMU (gates 1-5 pass). VT-x backend UNTESTED: only the H81
  can run it (QEMU TCG/Bochs no). A VMX bug can hang the H81: needs Josef's reset.
- Next: run `moire 8 vmx` on the H81; then grow the face body toward TempleOS:
  protected/long mode, its disk as a T-strand node (ATA/ATAPI port exits answered
  from a deduplicated image), its screen/keys as console nodes; SVM backend for AMD.

## H81 recovery (2026-12-20)
- gate6g H81 froze on the gate6h install (first DISK_WRITE, LBA 0). Josef asked to press reset; Rufus gate6h if the stick no longer boots. gate6i (OS 537ef75) = the fix above; ship gate6i instead of gate6h next.
- 2026-12-20 gate6i on H81 (Josef Rufus-flashed): ISO written over Ethernet to LBA 81920 (67 s). `moire templeos 3000`: loader ran ("Loading TempleOS" + ~63 dots), reached long mode (CR0 0x80000031, EFER 0x500, CS:RIP 40:D650), then exit 2 triple fault after 193 exits; ports 0x92, 0x61; text screen empty (it draws VGA graphics). gate6j (OS e8072c1) = interrupts kept out + fault report + 0x92/0x61 nodes. Next nodes after the fault is known: PIT 0x40-43, PIC 0x20/0xA0 as the face's own, VGA 0x3C0-3DF -> screen node, LAPIC/HPET MMIO, ATAPI.
- gate6j on H81: disk write after VT-x FIXED (`overlord disk` ok right after the face run). TempleOS loader clean, then #GP at 40:D650 = FS base MSR dropped. gate6k (OS 2b73eef) = face MSR state.
- gate6k on H81: hung inside the face (share never ended). gate6l (OS see git log) = share bounded. Josef consolidated his Windows folder and lost some files 2026-12-20; mirrors here are the source of truth.
- gate6l on H81 WORKS: `moire templeos` returned after 4,899,008 exits, face at 40:1224E spinning on CMOS UIP (ports 0x70/0x71). gate6m = CMOS node. No VT-x in this container (no /dev/kvm) and QEMU TCG has no nested VMX: TempleOS face can only be tested on the H81. Plain QEMU boot of the ISO + `xp` at the face RIP shows what it is doing.
- gate6m on H81: CMOS ok; next stop EPT at 0xFEE000F0 (APIC SVR) at 40:1FC48, PIT ports 0x43/0x40 touched. gate6o = face-owned APIC/IO-APIC pages + face-time PIT. Leaks still: RDTSC, CPUID identity, dedicated 512 MB.
- gate6o on H81 2026-12-20: FIRST TempleOS TEXT "TempleOS V5.030 12/12/17 22:36:47" written by TempleOS inside the face; both runs in one boot, ~4 s each. Stop: EPT 0xFED00000 (HPET) at 40:310F1. gate6p = face HPET page, counter advances per lattice tick.
- gate6p on H81: HPET ok; TempleOS kernel ran: "Enable IRQ's", probed IDE 1F0/170 (Nope), CD port prompt; #GP 40:10391 = FifoU8Ins from all-ones keyboard. gate6q = face_nodes.asm: ATAPI CD on 0x170 from the ISO node, kbd controller, PICs. Next: face timer interrupts (TempleOS scheduler needs IRQ0 / APIC timer injected in face time), keyboard keys from the substrate, VGA screen node.
- 2026-12-20 gate6q on H81: TempleOS BOOTED TO ITS DESKTOP inside the face: "0170 ATAPI Started Found", T: = its ISO (REDSEA), B: RAM, Home "T:/Home", MultiCore Start (single core), window manager (MENU bar, Term window) drawn in text mode at 3000 ticks, no fault, 0 machine interrupts, runs return in seconds. Next: face survives between commands (resume), keys from the substrate (hatch/shell -> kbd node), VGA 640x480 screen node, then seal RDTSC/CPUID, node table per fabric.
- gate6r (OS 71a1191): face kept between commands (VMCLEAR/resume), `moire templeos [ticks|new|screen|type <text>]`, face-time IRQ0 per tick + keys via its PIC, faults reflected to its IDT in 64-bit. Untested on H81 yet.
- gate6s on H81: TempleOS ANSWERS OUR KEYBOARD ("Install onto hard drive? NO", then "Take Tour(y or n)?"); clock runs, 1 interrupt per tick, CPU idle 1%.
- gate6t on H81: face screen in place (top 23 rows), one status line per command; Josef asked for photo. gate6u: console basics (PgUp/PgDn scrollback at 0x0CD0000, arrow history 0x0CDB000, reboot/halt/cls/history) in boot/runtime64.asm; QEMU-checked with monitor sendkey + xp 0xB8000. NEXT (primary): TempleOS release (immutable ISO node) vs private sandboxes (mutable, on the stick, survive restarts) via HDGL-SQL/genome.
- gate6v: say/hear (layer8_rf_modem/say.asm): sealed words over the rf link, sent twice + dedup (no ACK yet), `say key` shared secret (default = public link secret, stated). gate5.sh 6/6 incl. say same/other key. Josef wants: TempleOS comms (a face node its HolyC uses, carried over the lattice) and OUR OS SPUN UP INSIDE TEMPLE. Reliable next = ACK + resend (needs both cable directions).
- gate6v real cable 2026-12-20: Windows QEMU -> H81 `say` ARRIVED ("[say] 0x58B8AEB5 #1: hello from Windows"). H81 -> Windows: heard (peak ~330, SNR 31-36 dB) but no good frame: 279-byte frames, no FEC. hear stops at first locked frame (second copy unused). Next for say: short frames (header+words+tag only), FEC, hear tries every copy, ACK+resend.

## TempleOS face, step 1 built (gate6h, 2026-12-20)
- layer6_face/face_firmware.asm: `moire templeos [ticks]`. ISO node at boot-drive LBA
  81920 (RC: install_image_to_disk(0x80, iso, start_lba=81920)) -> RAM 0x08000000;
  face RAM 512 MB at host 0x10000000 (EPT 2 MB pages); firmware IVT stubs
  push ax / mov al,v / out 0xE8 / pop ax / iret answered by tf_fw; CPUID/MSR/CR exits.
- QEMU: ISO node loads (8472 sectors) + El Torito prepare OK; VT-x path H81-only.
- Next: whatever TempleOS asks for first (its ports list / EPT GPA / firmware calls
  in the report) becomes the next Omega node: ATAPI CD node, PIT/APIC timer
  injection per tick, VGA planar -> screen node, PS/2 keys node.

## Order of work (Josef's priorities as stated)
1. **Overlord hatch in the OS** (Ethernet, RTL8168 from Overlord v19 ported
   to 64-bit asm, raw EtherType 0x88B5, his opcodes; stage a new payload in
   RAM and run it without re-flashing; sealed with his key; build switch to
   remove for the immutable close-up). Ends Rufus round-trips.
2. **TempleOS as a true face**: inexorably linked, single core (no second
   core, nothing "beside"): a moiré of the substrate on the same core and
   the same flow of execution, as hdgl-faces' scheduler does (one face step
   per substrate tick). TempleOS source (public domain) is in his archive,
   TempleOS-master2.zip; its storage is the substrate's deduplicated store;
   TempleOS's own ring (HDGLRing0.HC, fixed) is its comm, speaking the
   ladder modem ported to HolyC with an HDA driver ported to HolyC).
3. **Synesthesia transport**: one frame, many carriers (3.5 mm both ways,
   HDMI audio → AV, Ethernet, USB, video), combined / best route.
4. **USB stick as substrate resource**: USB mass-storage driver in the OS;
   HDGL-SQL / genome records deduplicated → immutable shared face images,
   keyed private sessions surviving restarts.
5. Full-expressiveness C64 / Alpine faces (UNIVERSALITY.md).

## after gate6x (2026-12-20)
- Bench gate6x on the H81 + Windows QEMU: waterfall say both ways, tunnel zchg:// and hdgl:// both ways, then compare with tones.
- Waterfall: per-tone quality from the reference symbol (drop dead tones), longer frames, ACK + resend.
- TempleOS release: ISO as a GitHub release asset; pin its phimix fingerprint in the repo; face checks it when the ISO node is read (immutable release).
- Our OS inside TempleOS (HolyC launcher loads the flat-64 payload; comms via the face's lattice port -> outer substrate -> analog link); the inner OS owns a writable sandbox store on the stick, survives `moire templeos new`.
- All nodes contribute 100% of their resources to the lattice, abstracted per fabric/zero/golden-dome/router64 (shared gear memory, one node table). Faces stay moirés of the lattice.

## gate6y (2026-12-21)
- DONE: TempleOS release pin (phimix "TempleOS face release" = 5B8B8D2E9C62E4BB134D3EBF9E7E18B4, tests/isofp.asm), face checks it at ISO read.
- DONE: our OS inside TempleOS: build/inner.bin (-DHDGL_INNER, org 0x1C100000, LBA 1024), face reserves top 64 MB (E820 type 2), `moire templeos inner <cmd>`, TempleOS taught Hdgl("<cmd>"), inner say -> ports 0xEB/0xEC -> outer plays twice.
- NEXT: bench gate6y on H81 (VT-x face + inner). Then: hear into inner (frames inward via guest page), tunnel from inside, sandbox saved to stick (survives power cycle and `new` if chosen), all-nodes-share-resources (fabric Omega node table, shared 512 MB gear: wait for Josef's go on the gear).
- gate7d DONE: HDGL-SQL on any boot disk; inner sql via 0xED/0xEE. NEXT: face ATA hard-disk node backed by HDGL-SQL records (TempleOS own drive, dedup, append-only); then cores (AP bring-up, per-core lattice share, fabric node table, faces on any core); USB HID node if legacy mouse fails.

## 2026-12-21 16:30Z
- Work order now in PHYLLOTAXIS.md. gate7t (storage transform) awaiting H81 bench. Temple C: write bug still open.
