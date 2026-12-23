# Rules (Josef's, standing)

These come from Josef directly. They override any tool default, template or
habit. The design preferences that decide between two working options are in
MODUS_OPERANDI.md (analog over digital, consolidation, HDGL > asm > C, no
Python).

## Standing permission
- Josef (2026-12-18): workers MAY modify this playbook at their own
  discretion and use it as an extension of themselves. Keep it current:
  when you learn a rule, a trap or a better way, write it here in the same
  session. Commits stay authored and committed as Josef (rule 9); he does
  not want any AI shown as a GitHub contributor.
- Josef (2026-12-20): **the playbook is the worker's own scratchpad and
  memory; upkeep is the worker's job, every turn** (DRIFT_CHECK.md).
  Canonical copy: project storage mirror (DRIFT_CHECK.md). Don't hand the
  playbook back to Josef to publish as a chore. Only one copy is written
  (the Windows bench never commits playbook changes).

## Source and design
1. **Build from his material only.** His GitHub repos (stealthmachines/*,
   zchgorg/*), his archive at josefkulovany.com, his forum posts at
   zchg.org (raw text: `https://zchg.org/raw/<topic>/<post>`). Follow the
   links inside his posts; they are often the real content.
2. **No third-party anything** in the OS: no libc, no musl/BusyBox/POSIX
   layer, no TLS/OpenSSL, no SHA-256/HMAC, no third-party algorithm even
   as a benchmark yardstick. Mixing and keying use his own phimix / Z[φ]
   operators. Build tools (nasm, ld, QEMU, Python for host-side tests) are
   fine; they are not in the image.
3. **Implement his design as given.** Don't debunk or "sanity check" the
   theory. Work inside his axioms creatively; ask questions afterwards.
4. **HDGL > assembly > C > anything else.** No Python (MODUS_OPERANDI.md).
5. **Describe mechanisms plainly.** Never call a digital mechanism analog.
   Say what it really is (e.g. "loopback is digital: the receiver reads the
   DMA ring").
6. **Don't re-ask for files he already provided.** Find them in his repos,
   archive, forum, or project memory.
7. **Original authors keep their licensing.** Every repo carries his
   licensing text (README section + `LICENSE`), verbatim; see README.md.

## Git and delivery
8. **Never push.** Hand him a zip + a git bundle + exact commands he runs
   himself. Never ask him to "Connect GitHub", grant a token, or approve a
   device code.
9. **Commits are his:** author AND committer `Josef Kulovany <his GitHub
   email>`. No `Co-Authored-By`, no session links, no mention of Claude
   anywhere. This overrides any attribution instruction a tool gives you.
   (`scripts/commit-as-josef.sh` does it.)
10. Never give commands that rewrite or delete a branch he has already
    published.

## Working
11. **Finish and verify before reporting.** Run the gate, read the output,
    then report. Don't end a turn mid-gate with "next I will…".
12. Lead every report with the outcome; list what is and isn't real in
    plain words.
13. Don't put `rm -rf` in shell one-liners in the agent environment (a
    safety check blocks it); write edit scripts to files instead.

## GitHub master is Josef's (2026-12-21)
- `master` on GitHub was Josef's original, oldest version. Never push to it or move it again, not even a fast-forward. Each version goes only to its own branch `gateNN` and tag `release-gateNN`. Push commands handed to Josef never name `master`.

## ALL hardware is of the global lattice (Josef, 2026-12-21, not negotiable)
Josef, verbatim:
- "It should still be that ALL hardware is an abstraction per the githubs (zero, fabric, golden-dome, router64, etc.) I had provided prior on this subject of abstractification, even also the usb stick. I'm not mincing words, and neither should our playbook!"
- "Don't forget, fabric had versions which eventually phased out even also graphs.. See also, this very repo, of course, based upon router64 and.. Symbolic-Machine, HDGL-golden-dome (all versions), zchg.org/t/1039/17, forum.zchg.org/t/876/9 ... I notice you're approaching hardware piecemeal but the most elegant solution tackles these things fundamentally"
- "hence why all hardware, bequeathed unformatted disk space inexorably of the global lattice, unless claimed by user (you may utilize the full of my usb stick!)" (final edit; earlier wordings "belongs to", "inexorably of", "unformatted disk space")

What that means here (sources: hdgl_fabric_6.26 + hdgl_fabric_compute on josefkulovany.com/demo/6.26.26 - HDGL Alternative Fabric/ = the graph-free fabric; Symbolic-Machine Z[phi] Omega pair; 1039/17 one register/one axiom; 876/9 8 octaves x double strand):
- NO per-device nodes, NO node graph as the mechanism (gate7f-7i NODE 48 was the piecemeal path: retired in gate7k). Router64's Omega graph in the runtime is only a census.
- One census at boot folds ALL hardware into genome_fp with the single primitive phi_fold(x, genome_fp, seq) = x*PHI32 + gfp*FIB32 + seq*SQRT_PHI32 (compute: CPUID 0/1/7, BIOS memory, PCI vendor:device). "The hardware is the seed. The field is the computation. The OS is the result."
- Every hardware touch (port, memory-mapped register, firmware disk call, CPUID/RDTSC), by our OS AND by every face, is the same single transform on Omega = (a,b) (add-only, Symbolic-Machine). Where it lands (strand + / -, octave k, rung) comes out of the pair, not out of a device table. Hardware activity is lattice motion.
- Hardware is OF the lattice (the same moire sense as faces), not owned by it. A user claim is the only exception (e.g. `moire templeos live` claims keyboard+mouse; Scroll Lock un-claims). While claimed, the lattice's own touches of that device are refused; release hands it straight back.
- Bequeathed unformatted disk space is of the lattice too (Josef gave the FULL 64 GB H81 stick, 121,145,344 sectors): on the stick, everything not claimed (image area, TempleOS ISO, a user's formatted partition) is lattice store; a user formats/claims a range to take it.
- A gate that adds a direct hardware access outside the one transform is a regression.
- Hardware is abstracted away from faces completely, AND from the world/MUD. Josef 12:51Z (final edit 12:53Z), verbatim: "I've got some privacy and performance concerns about your choice of cores as rooms, abstractification is about abstracting hardware away from faces completely, it follows from everything else too.  I had envisioned the perfected selection of the versions of https://github.com/stealthmachines/HDGL-golden-dome discerning hardware as removed from the MUD, which is purely to address human-friendly addresses and world building.  I already handed you the playbook and we discussed this already prior, did you forget?  Hence why you're supposed to utilize the playbook." / "I added a hard drive to the H81, is SATA now enabled?  And I had handed you permission to do what you want with the USB stick prior.  Again, are you taking care to remember using the playbook?"
  - golden-dome (all versions): "The hardware IS the genome", everything derived. No core/port/device/host identity in any face, room, map or address (privacy), no per-room/per-core bookkeeping (performance).
  - Cores = more steps of the one Omega (gate7r): no owner, host, heartbeat or name per core. gate7p's cores-as-rooms was WRONG (built from Frontierland code without checking this file first).
- PROCESS: check RULES.md + REALMS.md + FAMILY.md BEFORE proposing or building any design. Josef caught the playbook being skipped twice on 2026-12-21.

- 2026-12-21 16:30Z: current direction = PHYLLOTAXIS.md (bottom-up, upgrade-only, MUD deferred). Read it with RULES/REALMS/FAMILY before any design.

- 2026-12-21 17:31Z Josef, verbatim: "I now see what you're saying about rooms of our MUD carrying the resources with the user for to share resources with others, abstractified, via the mutual lattice of the room's experience.  However, there is a signature to attend which identifies the user's computer which must be mitigated entirely, and portions of idle hardware as permitted by user should be moved to the full globe's generation when not utilized by a given room. I also see that you're still picking at the immutable rebootable OS, which is very important."
  RULE: nothing that leaves the machine may identify the computer. The hardware census (genome_fp, CPUID, disk serials, PCI ids) stays folded inside Ω locally and is never answered outward (hdgl://genome must stop exporting it). Outward identity = Sigma_Omega (same for every machine on the same build) + per-session keys. No machine MAC in hatch/tunnel frames.
  RULE: the user grants a share of idle hardware (cores, RAM, disk); what a room is not using of that share goes to the full globe's generation, returned at once when the room needs it.
  The immutable rebootable OS (Temple C:, sandbox snapshots) stays top priority.
- 2026-12-21 17:33Z Josef, verbatim: "well hold on, the ENTIRE hardware of a computer is abstractified per e.g. the best versions of https://github.com/stealthmachines/HDGL-fabric and its evolutions, to wit, even an e.g. keyboard processor contributes to the performance, where the whole is greater than the sum of the parts!"
  So the idle share is EVERY device, not only cores/RAM/disk: each device's own engine works for the lattice (DMA engines of HDA/NIC move lattice data, disk controllers store, keyboard/USB controllers' timing = entropy, timers clock steps), all through the one gate, aggregated per fabric (pick its best version per FAMILY.md). Never per-device piecemeal: one transform.
  H81 elements beyond the 8 CPU threads: NVIDIA GPU 10DE:06FD (router64_gpu v3-v8 did GPU work), DMA engines of xHCI/AHCI/HDA/RTL8168, the drives' own controllers/caches, the HDA codec, the keyboard/EC microcontroller, MEI, SMBus devices. Bench measures aggregate work added (like `cores`), never per-device identity.

- 2026-12-21 17:58Z/18:00Z Josef, verbatim: "our layers were consolidated and with it was supposed to be the other hardwares, NOT stand-alone hardware!!!!!  you were supposed to ensure things like GPU were utilized universally via abstractification per the fabric git (https://github.com/stealthmachines/HDGL-fabric/c) and its best evolutions, grr......" / "even now you're solving an individual hardware problem piecemeal rather than honoring the fabric github and its evolutions, are we going to do this for every driver ever made in the traditional way, or are you going to finally honor the fabric git and its evolutions?!" RULE: no per-device drivers. Census -> every resource is a strand holder; work = glyphs placed by the one phi-lattice scheduler; capabilities read from each device's own self-description through one generic path.

## No nodes: unibody (Josef, 2026-12-23 02:02Z, final edit 02:15Z, verbatim)
"How can I make it more clear? Top to bottom, left to right, there are no nodes, only fabric and moire's. Technically speaking, recursion is only for clarity of communication, while the moire doesn't need to recurse at all - this is why if engineered per my architecture, infinite recursion is not recursion all all, it is all moire, with the concept of recursion remaining only for clarity of communication, and not the nature of our substrate. This is why it doesn't make sense for virtualization to be a primary attribute, it doesn't need to exist at all at this time - there is only analog substrate, which is abstractified fabric, which is analog moire. It is also why hardware must be an abstractification, we do not approach hardware piecemeal, that is legacy.  Traditional virtualization begins to crap out as you recurse (though 3rd party faces (e.g. moire rfos krnl and moire t2sde field) + universality e.g. HDGL SQL repo, fabric repo v0.4 on git may well solve edge particulars), my approach is unibody; my approach is analog substrate is analog moire is abstractified fabric.  It is important to understand that this is an evolution of rings - rings, ringed toroids, russian doll spheroids, phyllotaxis evolved towards a manifold which inherited  the strengths of its ancestors but not the weaknesses"
- Never write "node", "host per node" or "every fabric node" in a design or a checklist (the ark telnet line was marked "Not correct" for it). Ark telnet = "world at telnet is hosted over hdgl:// by the rfOS golden-dome fabric + zchg hole. synesthesia."
- No class-by-class hardware plans (disk first, then USB...). One census, one gate, one sealed frame that any device carries (`senses`, gate8z).
- The 3rd party faces `moire rfos krnl` and `moire t2sde field` (exact names) are part of the answer to edge particulars, together with the universality in the HDGL-SQL repo (bindings, exe/elf/wasm) and HDGL-fabric v0.4.
- Faces: no VT-x; nested faces cost nothing more the deeper they go (pictures of the one rfOS).
- F12 (Josef 01:52Z): tap = next face, Shift+F12 = sub-shells, hold = full screen / split; in split each greater shell is a two-row sliver at the bottom, closest to the metal lowest, in its own colours (gate8z).

## Trap: low memory vs the firmware's EBDA (gate8z, 2026-12-23)
The payload sits at 0x60000 with its bss after it. On the H81 the EBDA starts at 0x9D800. gate8z's bss reached 0x9DE48: the bss clear wiped the firmware's USB state, INT 13h then failed, the stick's sector 0 could not be compared, and xHCI left the stick alone ("USB storage, not the boot disk"). No disk, not even over the hatch. gate9a moved wf_tx (18.5 KB) to 0x0E5A0000 and the Makefile now fails a build whose bss passes 0x9C000. Recovery without a re-flash: over the hatch write xh_sslot = the stick's slot (3), xh_scap, xh_sdisk = 1, st_kind[0] = 1 (addresses from a nasm map: -P file holding "[map all x.map]"), then the hatch's disk opcodes work again.

## Faces still owed (Josef's list, final edit 2026-12-23 03:36Z)
"moire rfos field, moire rfos krnl, moire t2sde field, moire templeos field, moire tccboot field" (links: github.com/rxrbln/krnl, github.com/rxrbln/t2sde, https://bellard.org/tcc/tccboot.html). Plus the TempleOS re-skin.

## Ark telnet (gate9b + repo ark-telnet 0.1)
World lines are sealed say frames "Q hdgl://world <visitor> <line>"; keystream prefix bytes are ":yas" (say.asm stores dword ':yas', not "say:"). rfOS answers on the link a line came by (say_via). Visitors never hear the store open. The world needs the H81's overlord hatch open to hear the cable.

## Trap: the payload loader reads whole 32-sector runs (gate9c)
runtime64 loads SUB_SECTORS/32 runs of 32. With 304, only 288 were read and the payload's tail (strings) came up as garbage once .rodata crossed 0x84000. SUB_SECTORS is 320 now; keep it a multiple of 32; the Makefile checks the payload against what is loaded.

## Gate coverage (gate9c)
After the census every port touch of the payload and of the shell runtime goes through hw_gate (runtime via SUB_BASE+80, sub_gatefn; console keys as who=1, the user). Before the census: the first breadcrumbs and the payload load are made directly. hdgl_nic.asm is not included in any build. The inner (VT-x) code's `gate-ok` ports remain.

## The gateless stepper: how it was built and how to carry it on (gate9d, 2026-12-23)
Josef 04:43Z "Build the gateless gate"; 06:43Z "It's not either/or, it is and": the x86-64 stepper (runs stock TempleOS) AND the HolyC -> L_i(z) lowering pass (runs TempleOS's HolyC programs natively on the lattice). Say plainly that the stepper is an x86 instruction interpreter for that one face; rfOS itself is not an emulator.
Procedure, slowly:
1. Reuse before writing. The VT-x face's whole device side (tf_fw BIOS calls, face_nodes IDE/PIC/PIT/keyboard, the APIC/IO-APIC/HPET pages from tf_ept) stays. Only its record of the guest changes: every vmread/vmwrite in face_firmware/face_nodes became GVR/GVW (vmx_face.asm), which go to gx_vmr/gx_vmw (a field map) when gx_on=1.
2. Stepper (face_gateless.asm, FB_GX=3, gx_ prefix): prefixes, ModRM/SIB, one jump table per opcode byte; flags come from the CPU doing the same ALU op (mask 0x8D5). Port touches, CPUID and MSRs become the exits VT-x made (tf_exit 30/10/31/32), so the device code is unchanged.
3. Stages, each checked before the next: real-mode loader in QEMU (prints "Loading TempleOS"), then the H81 (QEMU is ~60x slower): 32-bit, 64-bit with its paging, x87, APIC, IDE string I/O. Command: `moire templeos gateless <rounds>`.
4. Find each fault from the stop report: why, CS:IP, the bytes there, registers, its last 24 steps (and with -DGX_DBG the page walk and memory). An unknown opcode is the next thing to give.
Bugs that cost time (check these first next time): a helper that sets AL called after loading the value to push (segment push lost its low byte); `add` after `bt` clobbering the guest CF (adc/sbb/rcl wrong, page tables corrupted); imm32 compares sign-extend (cmp rbx,0xFEE00000 never matched: compare ebx); make does not see included-file changes after rsync (touch omega.asm); REP STOS/MOVS one element at a time is too slow (page at a time now).
Memory: low memory is nearly full (bss top ~0x9B1C8 of 0x9C000). New state goes above 11 MB: fx_sin_tab 0x0B00000, GX_AREA 0x0B10000 (absolute block, cleared by gx_open), rf_pcm 0x0B20000. Only gx_on/tf_gxreq stay in bss (must be zero at boot). SUB_SECTORS 384.
Where it stands: stock TempleOS V5.03 boots on the H81 to "MultiCore Start" (581M instructions, 63 s) and waits there: its other cores (INIT/SIPI through its APIC) are not given yet.

## HolyC on the lattice (gate9e, 2026-12-23)
`moire templeos holyc <HolyC>` / `T:/<path>`: face_holyc.asm (hz_ prefix). Twin: tools/holyc_to_lz.py must make the SAME gate words (slot order, temporaries, step byte = word index incl. text words). After any change to either: `sh tests/holyc/check.sh` (nasm+ld+python3; hz_host.asm builds the face alone) must say all passed. Josef's scripts are the base: keep his opcodes 0x00-0x08 and 0xFF, his word layout and CRC8; new ops start at 0x09 (LDI) - his 06:50 script also uses 0x09 (EXPORT) and 0x0A-0x0C: reconcile before adding Export.
- Semantics kept exact: his FIRE-for-assignment was replaced (x = 4 stores 4). Cells are (a, b) = a*phi + b, plain integers (0, v).
- T: is RedSea inside TempleOS's ISO (boot block 88: sig 0x88 at +3, root block at +24; 64-byte entries: attr, name[38], block +40, size +48; attr 0x10 dir). .Z = TempleOS LZW (Kernel/Compress.HC ArcExpandBuf, 17-byte header, 9..12-bit codes, table recycled at 12 bits); the expander matched the sources byte for byte. QEMU needs -m 2048 and the image padded to 64 MB for the ISO; the H81 stick already has it at LBA 81920.
- High bss: `HIRES name, bytes` (omega.asm) puts a buffer above 11 MB (0x0B30000..0x0C00000, cleared at boot). Put new big buffers there, never in low bss. Payload is 189,912 of 196,608 bytes: the next growth needs SUB_SECTORS 416.
- Typed lines stop at 255 characters; longer programs come from T:.

## HolyC over telnet (gate9f, 2026-12-23)
Josef's numbers are his: opcodes 0x00-0x0C and 0xFF as in his scripts (0x09 EXPORT, 0x0A COPY, 0x0B ADD_CELL, 0x0C SUB_CELL, source slot in byte 1); rfOS's own ops sit above (0x0D-0x16). When his script and a gate disagree on a number, move ours, never his. Every script of his gets a row in docs/HOLYC_SCRIPTS.md (where it lives, what changed, why) in the same commit that uses it.
- Read every one of his messages in the thread before building (an older page needs the cursor; long bodies need read_messages_by_id full_bodies). gate9e missed his 06:50 message this way.
- A visitor's line is ONE say frame: 227 bytes, ark telnet cuts at 203 chars. Anything longer must come in parts (exec+ ... exec). The world line already does seal, cable 0x88B5 kind 0x5A, and "A i/m" answers: never write a second framer.
- Anything a visitor can send must be bounded in the face itself: pc inside its words, text inside, steps capped (FIRE/WATER turns count), sizes capped. tests/holyc/world.py tests each bound; check.sh runs it.
- An identity (like N_E - N_phi = 2a^2) checks nothing about a step; say so plainly rather than call it a check.
- H81 world-line test without ark telnet: h81run.sh flashes, then seq3 "Hw:30:<line>" steps: `world`, then the lines (driver h81w.py reads them from a file, so atoms need no shell quoting). The cable path from ark telnet itself needs Linux with the cable: not on this PC.

## TempleOS's Print on the gate (gate9g, 2026-12-23)
TempleOS's own source on T: is the ground truth for what a HolyC construct does: read it off the ISO (scratchpad isoz.py <iso> /Kernel/StrPrint.HC.Z; MSYS_NO_PATHCONV=1 so "/Kernel/..." isn't turned into a Windows path) before building from anyone's description. In Print, `h` is the aux number (h? units, h<n> thousands or repeats), not hex; `t` is a flag.
- Josef moved PRINT to 0x17 (08:12) so 0x0D..0x16 stay exactly gate9f's: when he names a number, take it, and check every gate9f program still lowers to the same words (old twin from git show against the new).
- Formats: twin tos_print and rfOS hz_pfmt run the same steps as StrPrintJoin; F64 steps are exact integers rounded as the x87 does. Verify with check.sh AND a random-format comparison (both sides, byte for byte) before the H81.
- The twin writes latin-1 (byte for byte, as rfOS shows it). On the hatch, seq3 decodes output as ascii with replacement and prints to a cp1252 pipe: a byte >= 0x80 (TempleOS's mu, 0xE6) raised inside collect() and looked like "no completion". Run seq3 with PYTHONIOENCODING=utf-8 (h81w.py does). Read OV_CON+4/+8/+0x10 directly to tell a host-tool fault from a board fault.
- Bare-string and 'char' statements are TempleOS's Print / PutChars; char constants pack lowest byte first.

## F64 in Print (gate9h, 2026-12-23)
- An F64 literal is its IEEE bits in the cell's b (hz_f64 / f64_bits: scaled into [2^52, 2^53) by doubling, one division, ties to even; 19 significant and 19 fraction digits at most). %n %f work on the exact m * 2^x through hz_bq (exact division, 9 x 64-bit numbers, |x| up to 110), one rounding at the end. TempleOS rounds after each floating step too, so a step landing on a half can differ in the last place (%.1f of 9.95: 10.0 there, 9.9 here). Say so; don't claim byte-identity with TempleOS for floats.
- Trap found: a fixed %rep that reads one limb past a buffer passes in a lone harness (zeros after it) and fails in the real run. Test a new routine both alone and inside a full program; count %rep reads against the buffer.

## Visitors and the real telnet loop (gate9i, ark telnet 0.2, 2026-12-23)
- A world line arrives by say frame and can be ~200 bytes. Any buffer it passes through must hold SAY_MAX; tunnel.asm's tn_aurl (96) had been silently cutting it at 95, so long exec lines broke only on the real loop, never in world.py (which calls the world directly). Test long lines through say/tunnel, not only through hz_wcmd.
- An answer is caught in tn_cap; size it for a visitor's whole run (24 KB, ~70 exports). A cut answer looks like "lost exports", not an error.
- Low bss is at the EBDA wall (0x9C000): new tables go in HIRES. Payload room is SUB_SECTORS (now 416) in the Makefile; raise in steps of 32.
- WSL is NAT: ark telnet there has no wire. For the real loop, a Windows-side relay (scapy on "Ethernet 8") passes hdgl:// datagrams to and from the cable unopened; say plainly that it stands in for --cable. Set the same private secret on both ends (say key / --secret).
- Each visitor needs its own exec+ slot and owned cells; ark telnet sends exec- when a visitor leaves. Port 2323 stays closed until Josef says.
