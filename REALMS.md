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

## Mapping onto the OS
- Every resource is a room: cores, port ranges, rings, stick regions, faces' work. Live resources (cores, controllers, tunnel peers) are hosts. A user claim = a player holding a room; release = migration back.
- All cores = hosts. No scheduler: MADT census -> INIT-SIPI each AP -> each runs the same lattice step on its own strand (octave = core mod 8); rooms owned by (room index mod live hosts), migration log on join/leave.
- Private mutable faces = rooms with an address: zchg://lattice/temple/<name>, state = HDGL-SQL table temple_<name> (sector rows). The immutable ISO is shared ground (T:), not a room.
- UEFI: same stick carries BOOTX64.EFI: memory map, RSDP, GOP, then ExitBootServices at once; GOP also the path for Temple's graphics + arrow.
- AHCI: same storage transform as the USB stick. H81: SATA (0:1f.2) is DISABLED in its setup -> Josef must enable it before AHCI can be benched.

## Order (as built / planned)
1. gate7n: whole xHCI at boot, stick on our USB path (built).
2. gate7o: Temple's C: (ATA 0x1F0, master) = HDGL-SQL rows, private face address `moire templeos disk <name>` (built).
3. all cores as realm hosts.
4. UEFI + GOP (Temple graphics, real arrow).
5. AHCI (after SATA is enabled in H81 setup).

## Built
- gate7o (86f1283): Temple C: = HDGL-SQL table temple_<name>; address zchg://lattice/temple/<name>.
- gate7p (e7b8c0a, img 58bfb97a...8c08): `cores` = MADT census + INIT-SIPI-SIPI (start page 0x5000, stacks 0x36800000), 64 rooms owned by live hosts[room mod n], heartbeats, hand-over log. QEMU -smp 4 OK. Wake at boot only after H81 bench (an AP fault could reset the machine into a boot loop).
## Next: the human-friendly front (Josef: "MUD for to help with our HDGL SQL human-friendly mutable faces")
- Frontierland's command set as the way into the faces: n/s/e/w + map (rooms = face addresses), look (room state: its face, C: rows, keeper core), get/inv (claims), talk (say to whoever is in the room). Underneath: HDGL-SQL rows.
