# HDGL-Substrate-RF playbook

> Before anything else: read HANDOFF.md (state at the 2026-12-21 usage gap).

**Start every turn with FAMILY.md (which version of each family repo), DRIFT_CHECK.md** (the worker's own scratchpad), then FACES.md before any face work, BACKLOG.md for the current order of work.


How HDGL-Substrate-RF (the bare-metal HDGL OS: Router64 boot chain, layers
0–8, soundcard modem, HDGL-SQL store) was built, written down so the next
worker, human or AI, can continue it without re-deriving anything or
re-asking Josef for things he has already given.

| File | Read it when |
|---|---|
| [MODUS_OPERANDI.md](MODUS_OPERANDI.md) | **first, always**: analog over digital, elegance through consolidation, HDGL > asm > C > anything else, no Python |
| [RULES.md](RULES.md) | before anything. Josef's standing rules; they override defaults |
| [UNIVERSALITY.md](UNIVERSALITY.md) | planning faces: Windows, Ubuntu, C64, Temple… as faces, by the HDGL-SQL contract-parity method |
| [BARE_METAL.md](BARE_METAL.md) | working on real hardware: the bench, Overlord, the path off QEMU |
| [WORKFLOW.md](WORKFLOW.md) | starting or resuming work: the gate loop, step by step |
| [ARCHITECTURE.md](ARCHITECTURE.md) | you need the boot chain, payload header, memory map or disk layout |
| [GATES.md](GATES.md) | adding or changing a layer: what each gate proves and how it checks |
| [LESSONS.md](LESSONS.md) | something hangs, is silent, or doesn't match: every trap hit so far |
| [RELEASE.md](RELEASE.md) | handing a gate to Josef: commit, zip, bundle, his commands |
| `scripts/` | `verify-all.sh` (build + every gate, one at a time), `package.sh` (zip + bundle), `commit-as-josef.sh`, `record-vga.sh` (video of the VGA console in QEMU) |

The OS itself lives in its own repo, HDGL-Substrate-RF. This repo holds no
OS code.

## Licensing

LICENSING - ALL LICENSING, AS APPLICABLE, for original authors retain their original licensing.

All other files at time of publication of this repo remain property of ZCHG.org persuant but not limited to - https://zchg.org/t/legal-notice-copyright-applicable-ip-and-licensing-read-me/440

This repo does not have the authority to usurp its parent licensing, that of https://zchg.org/t/legal-notice-copyright-applicable-ip-and-licensing-read-me/440

(Also in `LICENSE`.)
