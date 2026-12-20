# Gates: what each proves and how

| Gate | Adds | Proof (script) | Result |
|---|---|---|---|
| 1 Ring & boot | L0, L1, L3, L4 in one payload under the Router64 chain | hosted runs (ring exit 161, float4096 FIRE/WATER, lattice LOCK, flash charge conserved) + 18 QEMU profiles (i440FX/Q35, RAM sizes, CPUs, ACPI off) reach 6/6 boot checks | 23/23 |
| 2 Genome + faces | L2 field, L5 basin, L6 faces | `face_ref.c` = asm tick for tick (20 000 ticks); `phi_pool_ref.c` shells/bases/locks = C; hosted and QEMU transcripts identical; C64 `PRINT 3+4`, Alpine hostname | 23/23 |
| 3 Audio DMA | L7 HDA + AC'97, polled | `rf cal` ladder captured to wav; `wavcheck.py` sees S0..S6 in order, one rung each, ≥ 30 dB separation; 0 underruns; PTT MCR keyed/released; no-card case | 6/6 |
| 4 Modem + store | L8 ΔΩ + modem, HDGL-SQL | `delta_ref.c` (asm = ZCHG-hole C, 400 blocks); hosted `rf loop` 4 kinds bit-exact; QEMU `rf send` per card/rate bit-exact, host `wavdemod.py` decodes the same frame (check value matches); `rf get` after reboot; Q35 says "no ATA disk" | 9/9 |
| 5 Real analog link | L7 input stream (HDA line-in ADC, AC'97 PCM-in), `rf recv` | two QEMUs joined only by an audio cable (PulseAudio null sink "cable", 48 k → 44.1 k → 48 k): sender `rf send`, receiver `rf recv` rebuilds bit-exact from what its ADC recorded, stores it, `rf get` reads it back; HDA and AC'97; plus one machine looped to itself (`rf send n line`, HDA mic + AC'97) | 4/4 |

## Writing the next gate
1. List its claims as sentences first; each becomes one `ok`/`FAIL` line.
2. At least one check must be independent of the guest (host reference
   code, host decoder of the wav, the original C).
3. Every claim prints its evidence line (numbers) above its verdict.
4. Gate scripts never run in parallel with each other (see LESSONS).
5. A gate that needs an external checkout (ZCHG-hole) prints `skip` with
   the env var to set, rather than failing silently.
