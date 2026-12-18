# Architecture reference

## Boot chain (Router64 v0.4, kept)
MBR (LBA0) → stage2 (LBA1, at 0x7E00: A20, E820 → 0x500, COM probe, base
word at 0x7FEC, `.drive` at 0x7FD7; **stage2 is full**) → runtime64 (LBA
2–65 at 0x8000, 32 KB): long mode, 1 GB identity map with 2 MB pages
(PML4 0x1000 / PDPT 0x2000 / PD 0x3000), **no IDT/PIC/APIC, no rings**,
shell `Router64-RF>` on VGA text + polled PC keyboard and COM1 (if a UART answers; LSR 0xFF = none).

runtime64 additions: real-mode INT 13h loads the payload (LBA 256, ≤128
sectors) to 0x60000; `.sub_boot_hook` / `.sub_shell_hook`; HDGL-SQL's router
patch (`sql`, `.disk_write`, `.disk_flush`, 256-byte line).

## Payload header (0x60000)
| Off | Field |
|---|---|
| +0 | `HDGLSUB1` |
| +8 | `sub_boot` → pass bitmask (0x3F = L0,L1,L3,L4,L2,L6) |
| +16 | `sub_dispatch` rsi = line → eax 1 handled |
| +24 | putc vector (runtime fills) |
| +32 | size · +40 lattice |
| +48 | capture (face mode: every line to +16) |
| +56 | prompt string or 0 |
| +64 | runtime's `sql` entry (payload → HDGL-SQL) |

## Layers
L0 Z[φ] ring (symbolic-machine3) · L1 float4096 (213 words) · L2 Q30 field
(`fx_*`) · L3 128-slot phi-lattice tick/consensus · L4 flash FIRE/WATER
ladder (seed from boot entropy) · L5 64³ phi_pool basin + Kuramoto →
GENOME64 · L6 face operator + C64/Alpine faces · L7 PCI soundcard, HDA
(CORB/RIRB, codec walk, cyclic BDL) / AC'97 (NAM/NABM, VRA), polled inside
the lattice tick · L8 ΔΩ (ZCHG-hole hdgl_delta) + octave-ladder modem.

## Memory (bare metal)
| Address | Use |
|---|---|
| 0x60000 | payload (64 KB max) |
| 0x0C00000 | C64 guest 64 KB |
| 0x0C10000 | audio DMA (CORB/RIRB/BDL), ring 0x0C20000 (16 KB) |
| 0x0C40000 | page tables for MMIO above 1 GB |
| 0x0D00000 | rf receiver capture ≤ 1.5 MB |
| 0x0EFF000 | HDGL-SQL vector (send, read, write, flush) |
| 0x0F00000 | HDGL-SQL module |
| 0x1000000–0x3DFFFFF | HDGL-SQL state + arena |
| 0x4000000 | phi_pool basin (~19 MB; needs ≥ 96 MB RAM) |

## Disk (512-byte sectors, image 81920 = 40 MB)
0 MBR · 1 stage2 · 2–65 runtime64 · 66 firmware glyphs · 256 payload ·
2048 HDGL-SQL module · 4096–77831 strands + `signs.hdgl`.

## Modem (L8)
7 tones at f0·2^k, f0 = rate/256; symbol = 256 samples, each tone whole
turns per symbol (DDS step 2^(24+k)), Goertzel bins orthogonal; on/off, 7
bits/symbol. Frame: lead silence · preamble 8 symbols (0x7F/0x00) · sync
0x2A 0x55 · `'Z''R'` atom len(2) symbol(8) ΔΩ check(8) · tail. check =
phimix(session key, header+packet). Rows: `rf(n, k, nq, r, sym, atom, dlt)`.
