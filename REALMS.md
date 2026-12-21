# REALMS — how the rest of the hardware joins the lattice (2026-12-21)

Josef 12:31Z: "glean what we've learned as to finish abstractifying the rest of the hardware per the playbook and my utterances prior, all cores, UEFI, ACHI, mutable rebootable Temple of HDGL SQL"
Josef 12:42Z (final edit): "This somewhat superseded face should help demystify  as to the particulars, be sure to read up on Frontierland's MUD realms.  Private mutable faces take up an address in this digital "world", MUD for to help with our HDGL SQL human-friendly mutable faces"
Source: frontierland5.zip (ZCHG v0.6 C daemon + frontierland1/frontierland MUD: browser_gateway.py, mud_terminal.c; zchg_store.c = HDGL-SQL C build, 8 strands point..octacube). RC write-up on Windows: Deploy World Computer\bench-logs-20261220-1955\ABSTRACTION-GLEANED.md.

## What the bench taught (every half-measure broke)
- BIOS 8042 emulation carried keys, dropped the mouse.
- gate7m took the xHCI for HID only: the stick fell off the firmware (INT13 ax=0x8000), ISO + store cut off.
- Temple's arrow lost: only its text layer reaches our screen.
- Whole = worked: census, hatch NIC, HDA through the one gate; gate7n whole xHCI at boot.

## Frontierland particulars
- Room owner is derived, never configured: owner = active_hosts_sorted[(x + y*W) mod n]; hosts alive by heartbeat TTL and hosting=true; any join/leave recomputes, each change logged as a migration {room, from, to, ts}. Players host while they play.
- Storage and network speak the same signed frame; 8 append-only strands; phi-tau of the key picks the strand (phi_tau & 7); authority per strand = highest-weight live host.
- zchg:// URI = session / claim identity.

## Mapping onto the OS (CORRECTED 2026-12-21 12:55Z; see RULES "ALL hardware")
- The MUD/world = human-friendly addresses and world building ONLY: places, and the private mutable faces at them. NO hardware in it: Frontierland's "hosts own rooms" is NOT taken over (Josef: privacy + performance; "discerning hardware as removed from the MUD").
- Hardware (all cores included) is abstracted away from faces completely: discerned into the lattice the golden-dome way (hardware IS the genome, everything derived). Faces see only lattice transforms.
- Cores: MADT census + INIT-SIPI through the gate; count folds into Omega; each AP advances the same Omega (64-step Fibonacci jump, cmpxchg16b) and rests. Nothing per core is kept or shown.
- Private mutable faces = places with an address: zchg://lattice/temple/<name>, state = HDGL-SQL table temple_<name> (sector rows). The immutable ISO is shared ground (T:).
- UEFI: same stick carries BOOTX64.EFI: memory map, RSDP, GOP, then ExitBootServices at once; GOP also the path for Temple's graphics + arrow.
- AHCI: same storage transform as the USB stick. H81 SATA ENABLED 2026-12-21 12:55Z with Josef's new 4 TB drive: 0:1f.2 8086:8C02 AHCI, ABAR 0xF7216000 (BIOS moved EHCI BARs: read BARs live, never hard-code), PI 0x10 = port 4 only, SSTS 0x123 3 Gb/s, SIG 0x101 ATA, BIOS drive 0x81 = 7,814,037,168 sectors. Whole drive = bequeathed lattice space unless claimed. PCI census now 14 functions (genome_fp changes).

## Order (as built / planned)
1. gate7n: whole xHCI at boot, stick on our USB path (built).
2. gate7o: Temple's C: (ATA 0x1F0, master) = HDGL-SQL rows, private face address `moire templeos disk <name>` (built).
3. all cores as more Omega steps (gate7r; gate7p's realm hosts withdrawn).
4. UEFI + GOP (Temple graphics, real arrow).
5. AHCI (SATA now enabled; 4 TB drive on port 4).

## Built
- gate7o (86f1283): Temple C: = HDGL-SQL table temple_<name>; address zchg://lattice/temple/<name>.
- gate7p (e7b8c0a, img 58bfb97a...8c08): `cores` = MADT census + INIT-SIPI-SIPI (start page 0x5000, stacks 0x36800000), 64 rooms owned by live hosts[room mod n], heartbeats, hand-over log. QEMU -smp 4 OK. Wake at boot only after H81 bench (an AP fault could reset the machine into a boot loop).
## Next: the human-friendly front (Josef: "MUD for to help with our HDGL SQL human-friendly mutable faces")
- Frontierland's command set as the way into the faces: n/s/e/w + map (rooms = face addresses), look (room state: its face, C: rows; no hardware), get/inv (claims), talk (say to whoever is in the room). Underneath: HDGL-SQL rows.
- gate7q (a391300): `world` MUD front (never shipped: it showed keeper cores).
- gate7r (0101ed0, img 1ac743ff...ac14): hardware removed from the world (look/map/inv show places and faces only); cores = more steps of the one Omega, hw_T uses cmpxchg16b once cores are awake. QEMU smp4/smp1 OK, gates 1-4 pass.

## 2026-12-21 16:30Z: MUD deferred (see PHYLLOTAXIS.md). KJV world held on branch kjv-world-hold.
