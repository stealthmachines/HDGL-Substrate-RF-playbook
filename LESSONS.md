# Lessons: traps hit, and the fix

| Symptom | Cause | Fix |
|---|---|---|
| Router hangs after edits to stage2 | stage2 is exactly full; COM base 0x7FEC / 0x7FF0 live in its padding | don't grow stage2; read the drive from `.drive` at 0x7FD7 (Makefile checks it hasn't moved) |
| QEMU "failed to get write lock" | parallel runs on one image | `-snapshot` (qemu_drive.py default) |
| float4096 wrong on long runs | carry not propagated; equal-compare bug in the original | fixed in the port, noted in LAYER_MAP |
| Faces never LOCK | phi_lattice_consensus summed 128 slots in 32 bits and wrapped | 64-bit sum (router's own copy untouched) |
| phi_pool lock states differ from C | C's A_EPS = 1e-9 and 64-bit spin | emulate A_EPS (×10^9 when A = 0), spin 64-bit; d_bits still differ by 3 bits (fixed point vs double), stated plainly |
| atan2 imprecise for small inputs | CORDIC precision | scale inputs up until bit 39 is set |
| HDA plays silence | QEMU ignores byte writes to SD_CTL+2 | write SD_CTL as a dword |
| HDA gain zero | set an amp on a pin with no out amp of its own → DAC gain zeroed | only touch amps the widget reports |
| wav truncated / start missing | QEMU wav backend buffers | silent lead-in and tail; qemu_drive terminates, never kills |
| AC'97 underruns | CIV/PICB read race | re-read CIV after PICB |
| 44.1k ladder leaks between rungs | rectangular window | Hann window, W = 1024 in wavcheck |
| `rf cal` took the `ac97` path | option matched on one byte ('a' in "cal") | match whole dword `'ac97'`, word `'44'` |
| Gate 3 wav check flaky | two gates at once: QEMU wav capture follows host timing | run gates one at a time (`verify-all.sh`) |
| segfault in zd_encode | `add rsi, [dword]` loaded a qword | `mov eax, [x]; add rsi, rax` |
| nasm: invalid effective address | `[rel label + reg]` (RIP-relative can't take an index) | `[abs label + reg]` in the flat METAL build, or `lea` first |
| Makefile built the wrong file | `$<` picked from a wildcard list | list the top file first |
| HDGL-SQL store in the payload overwrote things | store uses 0x1000000–0x3DFFFFF | moved C64/DMA/capture below 0xEFF000, basin to 0x4000000 |
| `sql` hangs on Q35 | no legacy IDE channel (AHCI only), ATA status reads 0xFF, BSY never clears | runtime checks status 0xFF and says "no IDE/ATA disk channel" |
| Capturing the store's output | it prints through the vector at 0xEFF000 | payload points the vector at its own sink (forwards to the console when not capturing) |
| Persistence test always empty | qemu_drive uses `-snapshot` | `QD_PERSIST=1` on a copy of the image |
| Josef's `git fetch x.bundle` failed: "not a git repository" | fetch needs an existing repo | give `git clone` first (RELEASE.md); bundles must include HEAD |
| Flash Λφ overflows | `fx_lambda` shifts x by 30: x < 2^33 | exact to frame 40, then Λφ(a_40) + (n − 40), stated plainly |
| No serial cable on the bare-metal box: shell fills with junk | port 0x3F8 with no UART reads 0xFF (LSR "data ready" looks set) | treat LSR 0xFF as no UART; console also on VGA text + polled PC keyboard |
| Showing Josef a QEMU run | serial-only output is invisible on a monitor | record the VGA console: QEMU `-display none`, monitor `screendump` every 0.2 s + `sendkey` typing, ffmpeg the frames (no Python) |
| Real H81: blinking cursor, nothing else | boot sector had no partition table and no BPB gap: USB sticks get floppy/ZIP emulation, the BIOS writes geometry into bytes 11–61 (our code) or reads go wrong | MBR now: `jmp short` + 62-byte BPB gap, far jump to 0000:7C00, active partition entry (type 0xDA, LBA 1, whole image), disk signature |
| Not knowing where a real machine stops | no output until the kernel's first line | breadcrumbs: MBR prints drive + lba/chs, runtime prints payload loaded / long mode / lattice seeding, all on screen (BIOS teletype, then VGA mirror continues below the BIOS lines) |
| Josef ran `git pull x.bundle` in a plain folder | pull/fetch need a repo | always `git clone` a bundle into a new folder (RELEASE.md) |
| `qemu-system-x86_64` not recognized on Windows | QEMU not installed / not on PATH | `winget install SoftwareFreedomConservancy.QEMU`, then call it by full path `& "C:\Program Files\qemu\qemu-system-x86_64.exe"` |
| Testing DAC → cable → ADC with no hardware | QEMU's wav backend records output only | PulseAudio null sink "cable" (44.1 kHz, so the signal is resampled like a real path): sender `-audiodev pa,out.name=cable`, receiver `in.name=cable.monitor`; pass `server=` and set XDG_RUNTIME_DIR (tests/gate5.sh) |
| AC'97 recording stopped after one lap | PCM-in halts when CIV reaches LVI | move LVI to (CIV + 30) & 31 on every poll |
| AC'97 recorded silence (peak 0) | mic volume (0x0E) muted at reset, record gain 0 | unmute mic 0x0008, line-in 0x0808, record gain 0x0808, record select 0x0404 |
| Receiver must listen for an unknown time | capture buffer fills | while no preamble is found, keep only the last 128 samples; onset level from 0.25 s of measured noise (max(300, 4 × peak)) |
| H81 (Lynx Point 8086:8C20): HDA present and enabled, but our init said "no controller found" | init failure fell through to the "none" message; Intel PCH HDA DMA is not snooped by default, so the controller reads stale CORB/BDL from memory while ours sit in cache (QEMU always snoops) | clear DEVC (cfg 0x78) bit 11 + TCSEL (0x44) 2:0, clflush CORB/RIRB entries; on failure print the step + GCTL/STATESTS/codec vendor |
| H81 `rf send` ring check failed (SNR 0 dB) though QEMU passed | real Intel HDA LPIB can return a passing value | read LPIB until two reads agree and lie inside the ring (gate5d: SNR 120 dB on the H81) |
| H81 console stuck in capitals, "1" typed as "!", commands answered "?" | a shift release (0xAA/0xB6) got lost | forget shift at Enter (a held shift repeats its make code); Caps Lock toggles letters |
| First real cable: Windows heard the H81 (clipping), QEMU-on-Windows guest got it ~40 dB down | QEMU dsound capture level; fixed onset floor 300; noise read during a burst | onset floor 64, noise = quietest of 4 looks; best bench is the H81 looped to itself (`rf send n line`), no Windows in the path |
| Remote Control on Josef's PC wrote helper files (incl. Python) when asked only to look | the instructions didn't forbid it firmly enough | instructions to Remote Control: no Python, no new tools, new log folder only, change nothing |
| `temple` (gate6a) handed the machine to TempleOS via INT 18h with a 0x50000 "mailbox" | worker treated a face as a boot chain + shared-memory drop | FACES.md: a face never leaves the OS, no hand-off, no mailbox; its own ring is its comm. Removed from the OS in the next version |
| Told Josef "TempleOS has no sound driver, so the cable link stays with our OS" | declared a limit we can remove ourselves | port our HDA driver + ladder modem into the face's language (HolyC) |
| Promised the Overlord hatch on 2026-12-18, then drifted to other work | no persistent list of promises | DRIFT_CHECK.md "Promises outstanding", read every turn |
| INT 13h AH=43h write from the long→real thunk returned an error | AL held garbage (AL = write flags: must be 0/1/2) | `xor ax, ax` before loading AH |
| 64-bit `lgdt` loaded a garbage base | gdtr written with a 4-byte base; long mode reads 8 | `dq` base in any GDTR used from 64-bit code |
| `overlord disk` reported a mismatch on identical data | the shared disk routine clobbered rbx/r12/r13 of its caller | save callee-saved registers in every wrapper |
| Overlord v19's staging buffer 0x40000-0x7FFFF overlaps our payload (0x60000) | different memory maps | stage at 0x10000-0x4FFFF; host sets STAGE_BUF_ADDR = 0x10000 |
| gate6b hatch closed the instant `overlord` was typed | Enter's release code (0x9C) still sat in the 8042; the loop closed on any byte | drain the 8042/COM on entry; close only on a make code; drop mouse bytes, prefixes, releases |
| gate6b hatch on H81: ping got no reply, Windows saw nothing from the H81 | port left out round 19's idle RX refresh; DMA coherency unverified on Intel PCH; no on-screen evidence | port every "round N fix" of a proven source; turn off PCIe no-snoop + clflush rings; always print what the NIC sees (frames, link, CR, RCR, descriptor) |
| gate6c hatch on H81 took one frame then went deaf | one RX descriptor re-armed per frame: a busy cable (Windows chatter) finds no free descriptor and this 8111 stops (RDU latched in ISR) | a ring of descriptors handed back one by one, IMR 0, ack ISR; quiet test links don't prove a busy one |
| remote_control.py timed out though the H81 answered every frame | host sends, then opens its listener; our hatch replies within 1 ms (round-19 boards were slower) | open the capture before sending; when no reply, capture both directions before blaming the target |
| first real-cable frame: 3 bit errors at low level, bit-exact at 75% | thresholds assumed off≈0; a click before the frame ended the listen | per-tone midpoint thresholds; re-search after false starts; print per-tone dB + raw bytes and compare with the reference frame |
| started a VT-x-only TempleOS face | reached for one vendor's mechanism as THE design | the substrate abstracts hardware (Omega graph, HDGL-fabric): one face_step contract, VT-x/SVM/interpreter as backends, face I/O only via Omega nodes |
| Bochs 2.7 rombios32 crashes (EIP = ASCII) with Haswell/Sandy Bridge models | emulator BIOS bug, not ours | don't sink time; test VMX backends on the H81 |
| new .asm included after rf_shell.asm landed in .bss and crashed | the previous include ended in `section .bss` | every included file starts with `section .text` |
| 64 KB buffer in payload .bss hung the metal build | payload bss runs past 0x80000 into EBDA/VGA | big metal buffers at fixed free RAM (0x0CB0000..), bss only for small state |
| H81 hung on the first install BIOS disk write after `moire 8 vmx` (gate6g) | suspected: vx_open left its own GDT+TSS loaded (VM exit also sets GDTR limit 0xFFFF) and CR0.NE set when the Overlord thunk dropped to real mode | gate6i: vx_close restores GDT/CR0/CR4 exactly; ov_bios13 closes any open VT-x session first. A face session must leave no trace on the substrate |
| TempleOS face printed one loader dot as "INT 08h", then triple-faulted in long mode | without external-interrupt exiting, the H81's real timer IRQ0 is delivered INTO the face through its own IVT/IDT | gate6j: PIC masked for a face session + external-interrupt exiting (ack + EOI); exception bitmap so the first fault is reported, not the triple fault. A face sees only Omega nodes, never the machine's interrupts |
| gate6i (GDT/CR restore) still hung the first BIOS disk write after a VT-x run; ISO writes before VT-x in the same boot were fine | real IRQ0 delivered into the face, face's IVT/IDT never EOIs the 8259 -> ISR bit stuck -> all IRQs blocked -> BIOS USB INT13 waits forever | gate6j masks the PIC for the session and EOIs on interrupt exits. Install new gates BEFORE any VT-x run in a boot |
| TempleOS face #GP at 40:D650 (`mov rdx,[fs:0]` then `cmp [rdx+8],'TskS'`) | face WRMSR FS_BASE was ignored, so FS base 0 read the IVT -> non-canonical pointer | gate6k: MSRs are the face's own state (VMCS-held ones to the VMCS, the rest in a face table). Find a face fault by dumping the same kernel bytes from a plain QEMU boot (`xp` at the RIP) |
| gate6k: `moire templeos 3000` never returned, H81 silent | VT-x preemption timer was rewritten at every re-entry, so a face that exits often (port polling) never runs out its share | gate6l: timer set once per share + "save timer value" exit control + exit cap per share. Every backend must bound a share by count, not only by time |
| 2nd `moire templeos` in one boot froze in the BIOS ISO re-read after a 4.9M-exit face run | firmware disk path after a long VT-x session still unreliable (cause not pinned; FPU state shared with the face was one leak) | gate6n: ISO node read once per boot, face x87/SSE swapped per share. Avoid firmware calls after a face run; reboot over the cable between experiments |
| Josef: downloads land in his `archive` folder, not Downloads | | tell him/RC "archive" |
| gate6n install froze on first BIOS write right after a face run that ended on an EPT stop (gate6m, APIC touch) | firmware path after any face run is still not trustworthy | RC reboots over the cable before every install; faces never use firmware disk after a run (ISO kept in RAM) |
| `make NO_OVERLORD=1` writes the same build/ files | a later plain `make` may say "nothing to do" and leave the wrong variant | touch substrate.asm (or check `strings build/substrate.bin`) before packaging |
| gate6r: TempleOS desktop reached ("Install onto hard drive (y or n)?") but no interrupts after 607, clock frozen, keys unread | its idle is `sti; hlt`: the HLT exit leaves "blocking by STI" set, so injection waited for a window that never opened | gate6s: clear the STI shadow on HLT exits (HLT completing ends it) |

## gate6w/6x (2026-12-20)
- Payload grew past 64 KB: SUB_SECTORS 128 -> 192. runtime64.bin must rebuild when SUB_SECTORS changes (Makefile is now its prerequisite); a stale runtime loads only part of the payload and the shell prints garbage strings.
- No POPCNT/LZCNT/BMI in substrate code: QEMU's default CPU has none and an #UD with no IDT is a silent hang.
- `mov qword [mem], imm64` does not exist: load a register first.
- `[rel X + reg]` is invalid: lea, then add.
- QEMU HDA: a machine that has played and then records on its own (no output running) hears silence; duplex (play+record) works, and the H81 hears after saying. Two-QEMU tunnel test is skipped (GATE5_TUNNEL=1 to try); prove the round trip on the bench.
- Shared rf_noise name existed (receiver noise peak, METAL): grep before naming.
- Fractal atoms: in 16 log-energy frames only ~10 of 65 atoms are separable at |corr| < 0.8, so static uses 8 (3 bits). Josef prefers full-band "waterfall" (keyed random-phase tones = white noise to anyone without the key).

## gate6y (2026-12-21)
- Inner OS (our OS run by TempleOS with Call(0x1C100000)) triple-faulted on return: the saved RSP lived in .bss and the first-call bss clear wiped it. Anything that must survive a "clear my bss" step lives in .data. Find guest triple faults with `qemu -no-reboot -d int -D log` and read the FIRST exception.
- The inner OS's first call must boot (sub_boot sets state up); a command first hit DivZero.
- Bench for the inner OS without VT-x: plain QEMU + TempleOS ISO + `-device loader,file=inner.bin,addr=0x1C100000,force-raw=on` + monitor sendkey + screendump (needs -m 3072 so 0x1C000000 is RAM). The H81 face reserves the region via E820 type 2.
- The hatch was "frozen" during long remote lines only because the doorbell WRITE32 was answered after the line ran. gate7a: ack first, ov_tick in long loops. Don't call a freeze from a slow command; call it from an unanswered ping.
- TempleOS prints "Requires 512Meg" when E820 RAM < 512 MB (transient, but give it 528 MB). Face guest RAM 592 MB, inner OS at 0x21000000.
- gate7d: an included asm file that ends in `section .bss`/.rodata leaves every later include's code in .bss (payload shrank 3 KB, silently). End every include with `section .text`.
- The runtime handles `sql` BEFORE the payload hook; to override a runtime command, make the runtime return 0 for that case.
- Store on USB/AHCI: store module disk vector (0xEFF008/10/18) -> INT 13h via the hatch thunk (bios_store.asm).
