# Modus operandi (hardwired: read first, weigh every choice against it)

Josef, 2026-12-18. These are preferences that decide between designs. When
two ways work, take the one higher on these lists. They sit above any
default habit of the worker.

## 1. Analog over digital
- **Analog-over-digital is the goal**: carry information as waves (tones,
  amplitude, phase, timing) through real analog paths, using digital
  hardware only as the means. A sound card's DAC → cable/radio → ADC is
  the reference path; a digital shortcut (reading the DMA ring, QEMU's wav
  file) is a test aid, never the product.
- Prefer **real hardware** over emulation. QEMU is a tool for catching
  crashes; it can't show the analog behaviour, and must not pull the
  design back toward conventional digital habits.
- When something is digital, **say so plainly**; never label digital as
  analog. Then name the step that would make it analog.
- Analog assets on the bench (use them): HDMI → AV converter, 15-1273 RF
  modulator, digital converters with analog passthrough, VCRs with analog
  passthrough, 3.5 mm stereo ↔ AV cords (sound card), Roxio USB ↔ AV /
  S-video capture (Windows only).

## 2. Elegance through consolidation
- Fewer, deeper pieces. Fold a new need into an existing layer before
  adding a layer; one mechanism serving two purposes beats two mechanisms.
- Reuse Josef's existing work before writing new (Router64, Overlord,
  ZCHG-hole, HDGL-SQL, the forum designs). Don't reinvent bare metal:
  his projects already reach it.
- Remove what a change makes redundant in the same change.

## 3. Language order
**HDGL (his .hdgl glyph language and designs) > assembly > C > anything
else.** No Python: not in the OS, and avoided in tooling too. Existing
Python test helpers are debt to retire (see DEBT below). Host-side tools,
when unavoidable, are C; better still, the HDGL OS checks itself on a
second bare-metal machine.

## 4. Purity
- No third-party anything in what we ship (libraries, algorithms, crypto,
  protocols). Build tools (nasm, ld, a C compiler, QEMU) are tools, not
  parts.
- His designs as given; work inside his axioms creatively.

## 5. Faces are the OS (Josef, 2026-12-20) — full doctrine in FACES.md
- A face is a moiré of the OS at all times; it never leaves the OS: no
  hand-off, boot chain, chain-load, VM-in-a-VM, "boot their OS then talk".
- Inexorably linked, never "beside"; single core for now: one core, one
  flow of execution, no faces on other cores.
- No traditional plumbing between face and OS (no mailbox, shared-buffer
  protocol, IPC/RPC). The face's own ring is its comm.
- What we built, we port into the face (HDA driver, modem, receiver).
- Synesthesia: every link is a channel of one fabric; best combined route.
- Storage is substrate (HDGL-SQL / genome dedup), never a block device.
- Immutable public face; private sessions persist across restarts.

## DEBT (against the above, to retire)
| Item | Why it exists | Replace with |
|---|---|---|
| `tests/qemu_drive.py` | types shell lines into QEMU over COM1 | C helper, or shell + QEMU monitor `sendkey` (VGA + keyboard console exists now) |
| `tests/wavcheck.py`, `tests/wavdemod.py` | host-side check of the audio file | the OS itself receiving through a line-in: done in Gate 5 (`rf recv`); the wav checkers stay only as the guest-independent check of Gates 3–4, to retire |
| `tests/*_ref.c` | compare asm with the original C | stay (C is the original's language) |
| Overlord's host tools (Python + scapy, Npcap on Windows) | Josef's working remote-control client | use as is for now; a C client later. Raw Ethernet on Windows needs a capture driver: open question |
| `rf send` loopback reads the DMA ring | first proof of the modem | done in Gate 5: `rf recv` hears only the ADC; next: a real 3.5 mm cable between two machines |
