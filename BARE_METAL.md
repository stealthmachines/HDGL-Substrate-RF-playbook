# Bare metal: bench, path, next gates

## Bench (Josef, 2026-12-18)
- **H81 Pro BTC**: first bare-metal target (more machines on request).
  Intel H81 board. Expected (unconfirmed, check on the board): Realtek
  RTL8111/8168-family Ethernet (what Overlord drives), a Realtek HDA codec
  with line-out/line-in/mic jacks, legacy BIOS (CSM) + UEFI, maybe a COM
  header. The OS needs none of the COM/serial parts now.
- **Windows PC** (Josef's desk): sends via HDMI → AV + 15-1273 RF
  modulator, USB, Roxio USB → AV, Ethernet, sound card; receives via USB,
  Ethernet, microphone (AV → mic).
- Analog gear: see MODUS_OPERANDI.md §1.

## What the image does on real hardware today
- Legacy BIOS boot from any USB stick / disk (`dd` / Rufus "DD image").
- Console on **VGA text and the PC keyboard** (polled port 0x60, USB
  keyboards through the BIOS legacy emulation) **and** COM1 if present:
  usable with just a monitor/TV and a keyboard. Through HDMI → AV → RF
  modulator, the console is on an analog TV.
- Soundcard: Intel HDA found by PCI class; line-out carries `rf cal` /
  `rf send` tones; PTT on the UART's RTS/DTR.
- HDGL-SQL store needs a legacy IDE/ATA channel: set the H81's SATA mode
  to IDE/legacy in the BIOS, or the store says it has no disk.

## Josef's prior bare-metal work to build on (don't reinvent)
- **Overlord** (github.com/stealthmachines/Overlord): 16 KB boot-sector
  agent, RTL8168 driver by hand (RCR filter fix, TX retry, ALDPS off,
  bounded RX wait), raw Ethernet EtherType 0x88B5: PING, READ32/WRITE32,
  READ_BLOCK, PCI config, disk read/write via a 64 KB staging buffer,
  GET_BOOT_DRIVE, REBOOT. Controls a machine from Windows with no reboot
  of Windows. Traps: run the controller elevated (Npcap no-ops silently
  otherwise); a second PS/2 keyboard freezes the box via SMM; idle link
  dies, use the keepalive.
- **GPU hardware emulator** (zchg.org/t/1104, #19–#21): Overlord payloads
  in unreal mode reading GPU BARs (Quadro NVS 295) 256 dwords per frame;
  visual heat-map mapping; a model checked against real silicon.
- **Baillie-PSW bare-metal solver** (zchg.org/t/1099): FIRE/WATER register
  orbit with the WATER check in the hot loop, UEFI BOOTX64.EFI handoff
  (ExitBootServices, GOP framebuffer heartbeat), AP wake by xAPIC
  INIT-SIPI-SIPI, AFSK line-out → line-in "analog air gap" and radio link
  (#14), jumbo-frame burst ideas (#13).
- **C64 analog substrate** (zchg.org/t/1094): the faces' origin.

## Path to the first bare-metal run (proposed order)
1. **USB boot, eyes on it**: `dd` the image to a stick, boot the H81 in
   legacy mode, watch the console on a monitor (or through HDMI → AV → TV),
   type `rf cal` with a keyboard. Proves boot, VGA, keyboard, HDA on real
   silicon.
2. **Overlord inside the OS** (consolidation): the runtime answers
   Overlord's 0x88B5 protocol itself (RTL8168 driver from Overlord v19),
   plus a console opcode, so Josef's existing controller reaches the HDGL
   OS: push a new image, reboot, read the console, without touching the
   box.
3. **Gate 5: the real analog loop** (receiver DONE in the OS, proven
   between two QEMUs; next on real cable): `rf recv` on one machine,
   `rf send` on the other. Bench order: QEMU on Windows (`-audiodev dsound`)
   line-out → H81 line-in; H81 line-out → Windows mic → QEMU `rf recv`;
   H81 line-out → line-in on the H81 itself,
   then H81 → second bare-metal box, then through the RF modulator / radio.
   Real noise, real attenuation, real SNR; thresholds from the preamble
   already adapt.
4. UEFI path (from 1099) for boards without CSM.
