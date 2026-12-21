# PHYLLOTAXIS: the elegance consolidation (from 2026-12-21 16:30Z)

Josef, 2026-12-21 16:03Z (final edit 16:30Z), verbatim, with his two attachments
(Pasted text.txt and the .mhtml of the same Google AI-mode thread, "the same thing
expressed differently"):

> "The two attachments are the same thing expressed differently. We are to take a mostly
> bottom-up (last prompts of attached) approach to this elegance consolidation move, ensuring
> upgrade-only decisions and methodologies, deferring MUD work until later on (except where
> already complete) as to to built out the attached now, but not deferring mutable/rebootable
> OS + hardware abstractification + HDGL SQL improvements except as superseded by the
> attached; and as to update our playbook"

## Order (bottom-up = the attachment's last prompts first)
1. **gate8a, emergence + identity.** phyllotaxis/core.asm: soft_mul, div128_64_soft
   (restoring shift-subtract), emerge: F0..F93 by addition, K_64 = floor((F92<<64)/F93)|1
   (= 0x9E3779B97F4A7C15), r_base = F7-2 = 11, radii^2 121/484/1024, F19 = 4181,
   floor(100*F76/F75) = 161 (standalone exit code), dtheta = floor((F22<<16)/F24) = 25032.
   No mul/div/FPU/SSE. Emerged K_64 replaces every literal 0x9E37... in the code.
   Sigma_Omega = phimix128(K_64, LBA 0..2047 || ISO LBA 81920..115807), printed at boot,
   `omega id`, hdgl://omega/<32 hex>; tests/isofp.asm folds both ranges; `make gates` prints it.
2. **gate8c, safe flash + sealed hatch** (8b went to the mutable Temple fix). Back up LBA 0..4095 over the hatch before flashing,
   flash img[:2048*512] only, keep a fallback image. Hatch frames carry a phimix tag.
3. **Mutable OS (not deferred).** Temple C: writes reach temple_<name> (open bug: installer
   DskPrt writes never arrived); sandbox snapshots at LBA 115808+ (`moire templeos save`).
4. **Manifold ring.** Polled "ZRPHYLLO" ring at 0x21100000 replaces inner ports 0xE9/0xEB-0xEE.
5. **Strands.** One 64-byte 'Z','R' DeltaOmegaSlot frame (phimix tag at +0x38) on every strand:
   0-2 HDA tones/waterfall/static, 3 hatch, 4 block store, 5 `rf carrier earth`.
6. **Collapse** layer0..9 + store into phyllotaxis/{hdgl_phyllotaxis.hdgl, core, basin,
   manifold, strands}.asm, three targets by STRAND_MASK; tests/gate_suite.sh (`make gates`).
Also still owed (not superseded): UEFI + GOP, runtime loader and store module through the gate.

## Upgrade-only decisions (nothing that works today is taken away)
- phimix stays byte-exact (ISO pin, say/hear, SQL depend on it). K_64 is emerged, not typed.
- The attachment says dtheta = 25025; the formula gives 25032 (checked twice). Gates use 25032.
- Hatch sealing: unsealed frames keep working until the Windows-side signer ships with it,
  so the bench is never locked out.
- Inner ports are removed only after the ring passes the same checks.
- Earth strand described plainly: HDA audio output into ground electrodes, integer NCO.
- Every step = new gate name, gates 1-4 must pass, img[:2048*512] only.

## MUD: deferred
- Done and kept: gate7r world (places + faces, no hardware, no killing).
- KJV world (Solomon's temple, whole Bible as places, time per the KJV) is on branch
  kjv-world-hold (66 books, 30663 verses, 190 places, QEMU-tested). Not shipped until Josef
  picks the MUD back up.

## Built
- gate8a (branch gate8a-phyllotaxis, OS 2371d91, img 78205e41...3f1e): phyllotaxis/core.asm
  (ph_emerge, ph_mul, ph_div, all self-checked), [ph_k64] used in substrate chk_lattice,
  face_operator (FACE_K gone), face_disk, rf_static x2, ladder_min. Still typed: store/hdgl_store.asm
  (separate module binary) and layer4_flash/seeded_final.asm (not built). Sigma_Omega at boot
  (after st_boot), `identity`, tunnel view hdgl://omega, `make identity [ISO=...]`,
  tests/isofp.asm IMG ISO. Conventions (agreed with the Windows port): key = K_64 8 bytes LE;
  ISO span = 33888 sectors zero-padded; no ISO on disk = boot area only (OS and tool agree).
  gate7r + V5.03 = A9A43100E423AE0775F74C2CF15CF5E4 (two independent computations agree).
  gate8a + V5.03 = 37B189CB372C1ADE84A836D7DE2A2E7E (QEMU boot print = make identity).
  Gate 1 timeout 40 -> 75 s: the 1 MB identity read is slow only with 18 TCG guests on 4 cores.
- gate8a benched on the H81 17:05Z: identity matches Windows, boot within 30 s, 4 TB SATA served, all old checks unchanged. Stick LBA 0..4095 backed up in bench-logs-20261220-1955.
- gate8b (branch gate8b, OS c2d0fbf, img dcfc4f7b...4199, identity with V5.03 7283C33D...EE83): TempleOS sends no FLUSH CACHE (DskATA.HC has none), so C: writes sat in RAM until 4096 or a face change. Now an idle write-back after 128 face rounds (only with the store open). 0x37/0xF9 SET MAX accepted. TempleOS write path: WRITE MULTI EXT 0x39, one sector per DRQ by rep outsd (ATAWriteBlks). DrvChk fault after CopyTree still unexplained: needs the H81 screen during the installer.

## 2026-12-21 17:17Z correction (Josef): the two docs ARE the consolidation
Josef, verbatim: "I thought that the two docs I had handed you were the clue to consolidating our layers to one elegant manifold?  No?"
Yes. "Bottom-up" = the ORDER of building the manifold, not a reason to keep patching the old layers.
Build order from here (each a gate, gates 1-4 + identity every time, img[:2048*512] installs, hatch unsealed unless turned on):
1. DONE manifold step A (ea7e036): layer0..9 + store moved into phyllotaxis/{core,basin,strands,manifold}/, root phyllotaxis/omega.asm. Image byte-identical to gate8c (proof nothing was lost).
2. DONE-ish step B (gate8d): four module files core/basin/strands/manifold.asm included by omega.asm; hdgl_phyllotaxis.hdgl (the one glyph Ω, Δθ 25032); STRAND_MASK 0x3F/0x37/0x40; tests/gate_suite.sh + `make gates` (purity counts per module).
3. Temple C: inside the manifold: ATA command trace (`moire templeos disk trace`), then fix why DskPrt writes nothing (it returns 0 at once: Mount/BlkDev type/IDENTIFY). Strand 4: sandbox snapshots at 115808+ (`moire templeos save`).
4. The ring at 0x21100000 ("ZRPHYLLO") replaces the inner OS ports 0xE9/0xEB-0xEE (count printed by the suite, now 16).
5. One 64-byte DeltaOmegaSlot frame on every strand (tag at +0x38); then `rf carrier earth` (strand 5).
6. Basin tiers SEED/WHRL/CRWN/ERTH; core cycles (YIN, NORM_CLOCK, ROT_I); purity counts driven to zero module by module (now core 16, basin 86, strands 205, manifold 31 mul/div source lines).
Phimix itself stays byte-exact (it uses no K_64): K_64 is grown and used wherever the code had it typed.

## 17:31Z additions (Josef) to the build order, after step 3 (Temple C:)
3b. Machine signature removed from everything outward: hdgl://genome answers without the census, hatch frames with a session MAC, census only inside Ω. Check: two machines on the same build answer identically.
3c. `share` setting: the user's granted idle share of the WHOLE machine (every device's engine, per HDGL-fabric's best version; 17:33Z) works for the globe's generation when no room uses it.

## Built since
- gate8e (benched 17:4xZ): manifold works on H81, seal works with the Windows signer (signed obeyed, unsigned ignored, signed `seal off`). Trace: TempleOS only ever sent IDENTIFY (master E0, slave F0) x3, never NATIVE MAX/READ/WRITE.
- gate8f (branch gate8f, img fabf0aa5...fd66, identity with V5.03 41D4D95D...DF1A): absent slave now reads 0 (ATAInit's BSY poll with F0 still selected got 0xFF forever, so BlkDevInit failed and Mount/DskPrt returned 0). Rebootable Temple: `moire templeos save/restore`, LBA 115808+ ('ZRSNAP01' header written last, Sigma_Omega bound, phimix(K_64) tag over all; state = mf_snap0..mf_snap1 + 0x0CB0000 128 KB + nonzero guest pages; C: from HDGL-SQL, td_load after; ISO + inner reloaded). QEMU test build -DSN_TEST passed across two boots + tamper refused.

## 18:00Z: FIRST in the order (before 3b): the whole machine as one fabric per HDGL-fabric/c, no stand-alone hardware, no per-device drivers. See HANDOFF.md.

## Built 8g: 4b block store for Temple snapshots (strands/blocks.asm, ZRSNAP02). C:/ISO/SQL + fetch by hdgl://omega/<id> still owed.

## Glean review (17:35Z request; the bench's GLEAN-REVIEW.md) — added to the order after Temple C:
4b. Strand 4 dedup: every 4 KB block named by phimix128(K_64, block) and stored once (C: sectors, snapshots, SQL strands, the ISO's own blocks); a snapshot = manifest of block ids (its own Omega id names it); fetch by hdgl://omega/<id> from peers over the tunnel, verified on arrival; requests name content, never the asker's hardware. Bench: snapshot twice = ~0 new blocks.
4c. Automatic seed snapshot on UNLOCK->LOCK besides `moire templeos save`.
5b. Core algebra in core.asm: yang_inv S, YIN w<-w^2-2 from 3 (3,7,47,2207,4870847), NORM_CLOCK Q=(-1)^k, sign test 5a^2 vs (2b+a)^2, euler (0,-1), Frobenius p mod 5 readout, ROT_I/NULL_GRID; `phyllo` status command.
5c. Basin tiers SEED/WHRL/CRWN/ERTH: arms and 3-axis precession as sliding Fibonacci 3-tuples (emerged, not typed), z_fold, 128 nodes stepped by dtheta, cross-tier lock gate. genome_fp stays local (17:31 rule), never in an outer tier's output.
5d. Ring atoms: CONSOLE, SAY_TX/RX (Hdgl("hear")), TUNNEL_REQ, SQL_REQ/RES, SANDBOX_SNAP; inward delivery with the crown blind to the seed's plaintext.
5e. Strand frame: the doc's 64 B slot (phimix at +0x38) vs the hatch's seq+16 B tag: use one frame with seq (replay guard) + 16 B tag on every strand.
5f. Purity gate: no mul/div/FPU/SSE in core, no 0xE9/0xEB-0xEE in the manifold, inner fits 0x21101000..0x25100000, NO_OVERLORD build in the suite.
5g. Loader/store module through the gate (ties to the 17:33 whole-hardware rule). HDA DEVC bit 11 snoop; i217-V RCTL 0x04008802 for non-H81 nodes. Earth frequency: the doc has 39.19 and 39.15: emerge one (5 x 7.83 = 39.15).
Seal stays OFF by default until Josef says (docs say on; signer works now).
