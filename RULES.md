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
