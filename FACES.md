# Faces (doctrine, Josef 2026-12-20: read before touching any face)

**A face is a moiré of the OS at all times.** The face and the substrate are
inexorably linked: the face never leaves the OS, and the OS never leaves the
face. There is **no hand-off**, ever.

- **Inexorably linked, never beside** (Josef 2026-12-20: "how could a face
  depart from a body? It could not."). Never describe or design the
  substrate as running beside, alongside, under, or behind a face.
- **Single core, for now** (Josef 2026-12-20): face and substrate share one
  core and one flow of execution. No face on a second core, no AP wake for
  faces. (Worker proposed "substrate on a second core beside TempleOS";
  rejected.)

## What a face is NOT (each of these is a dogmatic reversion; don't build it)
- **A boot chain dressed up as a face.** Dropping to real mode, INT 18h /
  INT 19h, chain-loading a boot sector, "summoning" an OS that then owns the
  machine. (Done once in gate6a `temple`, 2026-12-20; Josef rejected it the
  same day; removed in the next commit. gate6a stays as a delivered version,
  never extended.)
- **A mailbox / shared-memory drop** as the face's communication. Memory
  addresses with tags (">MAP" at 0x50000) are traditional plumbing. At most
  a stepping stone that must be named as such and scheduled for removal.
- **A CPU emulator** running the original's machine code instruction by
  instruction (from the start: faces are projections).
- **Watered-down look-alikes**: Josef (2026-12-18): today's C64 and Alpine
  faces lack the originals' full expressiveness. Full expressiveness is the
  target (UNIVERSALITY.md), reached by projection, not by emulation.

## What a face IS
- A projection of the one substrate state, alive every tick (the face
  scheduler in Josef's hdgl-faces: one face step per substrate tick,
  interleaved, never a separate process).
- **Private per moiré**: each face's state is keyed by its own lattice
  coordinate (hdgl-faces: privacy token = phi_fold(settle_genome ^
  session_coord ^ face_id)); a face can't read another's tape.
- **Its own ring is its comm.** A face's link to the world is a ring inside
  the face (e.g. Josef's HDGLRing0.HC, Z[φ] exact pairs, in TempleOS)
  speaking the same analog language as the host's ring: the octave-ladder
  tones (Layer 8), over whatever route exists (see Synesthesia below).
  The modem is ours and portable: port it (and the HDA/AC'97 driver) into
  the face's own language (HolyC for TempleOS) rather than declaring "the
  face has no sound driver".
- **Storage is the substrate's, deduplicated**: a face's disk is HDGL-SQL /
  genome records, deduplicated, giving a compact, universally reachable,
  **immutable** shared face image; each user's **private session** survives
  restarts as its own keyed records on top. The 64 GB USB stick is a
  resource of the substrate (never a traditional filesystem mount for the
  face).

## Synesthesia
Josef: "synesthesia demonstrates amenability to interfacing across literally
anything." Every physical route is a channel for the same ladder signal:
stereo 3.5 mm (both directions), HDMI audio → AV, Ethernet, USB, video (AV /
RF modulator). The link layer always finds the best combined route, or a
route of its own. Design transport as route-agnostic: one frame format,
many carriers, combined.

## Bench routes (2026-12-20)
- H81 green (line-out) → Windows pink (mic)
- Windows RTX 2060 HDMI audio → HDMI-to-AV (stereo) → H81 pink (mic)
- Ethernet: H81 RTL8168 (3:0.0) ↔ Windows "Ethernet 8" (Realtek)
- USB: H81 ↔ Windows

## Hardware agnostic (Josef 2026-12-20: "our substrate is supposed to be hardware agnostic and even abstractify hardware", see HDGL-fabric)
- The substrate already sees the machine as an Omega graph (boot census: every PCI
  device an Omega node, type -> DNA base A CPU/runtime, C mem, G io, T storage;
  genome and config derive from it; drivers come in families with fallbacks, e.g.
  fabric hdgl_nic.asm e1000 + RTL8168).
- A face NEVER sees real hardware. It sees Omega nodes the substrate presents: its
  disk is a T-strand (HDGL-SQL / genome, deduplicated, immutable + private session),
  its sound/comm is our modem, its screen/keys are the substrate's console node.
- Stepping a face's original CPU code is ONE contract: face_step(face, tick budget)
  -> returns with the I/O it asked for, answered from the Omega graph. Backends are
  interchangeable accelerators of that contract: Intel VT-x, AMD SVM, and a portable
  interpreter (the hardware-agnostic reference; slow). Never write face code against
  one backend; never let a backend leak into the face or the doctrine.
- Consequence: a face is portable between machines and over the fabric, because it
  holds no hardware state of its own.

## Josef's earlier Temple pieces (temple4, Combined Substrate, 2026-07-11), read 2026-12-20
- HDGLAgent.HC: self-mutating HolyC agent (ExePutS each tick, skills chosen by a
  delta, PhiFold32 integrity chain; its lattice is F64 via Sqrt(5.0), unlike the
  integer-only HDGLRing0.HC). KEEP: live self-mutation via ExePutS = the face's
  native mutable surface.
- PaneBus.HC: file bus /lattice/bus/{to,from}_bot fed by a Linux sidecar. DO NOT
  reuse the bus (a mailbox; Josef ruled mailboxes out). The face's comm is its own
  ring over our sound link / Omega nodes.
- Neither compiled on real TempleOS yet.

## Memory is a shared gear, never dedicated (Josef 2026-12-20)
"dedicated RAM isn't the proper abstraction. Think of 512MB as a shared gear on our
lattice - unlike a virtualization ... there is no dedicated RAM, and the same 512MB
of RAM is moire'd across the lattice." gate6h's carve-out (512 MB at 0x10000000,
EPT 1:1) is a stepping stone only. To do (when he says go): one shared region
moire'd across the lattice for all faces and the substrate; each face's view is a
phase/offset of the same gear, not its own slice.
