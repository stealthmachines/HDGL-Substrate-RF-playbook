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

## ALL hardware is an abstraction (Josef, 2026-12-21, not negotiable)
- Every piece of hardware, the USB stick included, is reached ONLY as an Omega node, per Josef's repos: hdgl-zero, HDGL-fabric, HDGL-golden-dome, hdgl_router64 (and the rest of that family, FAMILY.md). No layer, face, store or command touches a port, MMIO register, firmware call or disk sector directly. As fabric does it: a request is a TRANSFORM applied to a node (Omega_n+1 = T(Omega_n): request fields in the node, named transform like STORE_READ_FRAME, state REQUEST -> EXECUTED -> READY); the node's backend carries it out. No call-slot driver tables. The graph is the genome (CPU A, MEM C, IO G, COMPILER/STORAGE T); across machines one Omega graph = one OS.
- Node table = router64's Omega graph at 0x200000 (128-byte nodes: identity, type, subtype=backend, state, caps, parent/child/sibling, transform, flags, data0; +80.. ops). Classes per fabric (CPU, MEM, IO, COMPILER/STORAGE...).
- A gate that adds direct hardware access is a regression. A gate that touches a still-direct device must move it behind a node or list it below.
- Still direct (debt, move each behind a node): HDA/AC'97 soundcard (layer7), RTL8168 NIC in the hatch (runtime has its NIC node 9 but overlord.asm drives MMIO itself), 8042 keyboard/mouse (console + tf_phys), PIC/PIT/CMOS of the machine, VGA text screen, COM1, CPUID/RDTSC leaks into faces, the hatch's own disk opcodes.
- Done: boot disk = NODE 48 STORAGE (gate7f, transforms since gate7h, in the genome sequence since gate7i: `genome omega` = fabric omega_type_to_base + djb2, low 32 bits seed the basin; node linked under IO): HDGL-SQL, TempleOS ISO node, inner OS image all go through it.
