# Universality: every OS as a face

Long-term goal (Josef, 2026-12-18): **Windows as a face, Ubuntu as a face**,
alongside what is already faced or in hand: C64, Temple, Alpine, the GPU
emulator (zchg.org/t/1104: a device's register contract checked against
real silicon), HDGL-fabric, Router64. The rosetta is the method that
made HDGL-SQL run under every SQLite binding
([HDGL-SQL-playbook/UNIVERSALITY.md](https://github.com/stealthmachines/HDGL-SQL-playbook/blob/main/UNIVERSALITY.md)):
don't imitate the other system's insides, **be its contract exactly**, and
prove it by running the same thing on the real one and on ours and diffing.

## The HDGL-SQL pattern, mapped onto faces

Devices are faces too: the GPU emulator is the same method aimed at a
card (its BARs, registers and command ring are the contract; Overlord
dumps of the real Quadro are the diff target). Fabric (the NIC/wire) and
Router64 (the boot/router shell) are the faces the substrate already wears.

| HDGL-SQL | Face |
|---|---|
| the program loads `libsqlite3.so.0` / `sqlite3.dll` by name | the guest program finds its OS by the contract it calls: C64 vectors, Linux `syscall` numbers, Windows DLL exports |
| **symbol parity**: exactly the 287 (290) functions | the face answers every entry point of that contract (C64: `$0326` CHROUT, `$0277` keyboard, `$0400` screen…; Linux: the x86-64 syscall table; Windows: the exports of `kernel32`/`ntdll` the program imports) |
| **header parity**: real constants and struct shapes | real errno/NTSTATUS values, struct layouts (`stat`, `PEB`/`TEB`), the auxv/stack layout at entry |
| **behaviour parity**: what bindings rely on | what programs rely on: file semantics, process start, time, console |
| two ways in: load the library / compile the one file | two ways in: run the guest's own binary on the CPU (ELF / PE loaded by the face) / build the guest program against the face's own headers |
| check: each binding's script on SQLite vs HDGL-SQL, diff, and the signed store must exist | check: the same program on real Ubuntu / Windows vs the face, diff the output, and the face's lattice must have observed it (genome / checkpoint) |

## Why it fits the substrate
- A face is already "the guest's contract, realised by the lattice": the
  C64 face has no 6502 emulator and no ROM; the contract (vectors, screen,
  keyboard buffer, jiffy clock) is answered by asm and observed into the
  lattice. Ubuntu and Windows are the same idea with a bigger contract.
- x86-64 guest code runs **natively** on the CPU (no emulator, in keeping
  with "never CPU emulators"); only its calls into the OS reach the face.
  The face is where those calls become lattice operations: files in
  HDGL-SQL, console on the face surface, time from the lattice tick.

## Levels (each one shippable)
1. **Look-alike face** (where Alpine is now): the console and commands
   answer from the lattice. No guest code runs.
2. **Contract face**: guest binaries run. Linux: an ELF64 loader + the
   syscall table (start with the ~40 calls a static BusyBox-free program
   uses: read, write, open/openat, close, fstat, mmap, brk, exit_group…).
   Windows: a PE32+ loader + the exports a console program imports
   (`GetStdHandle`, `WriteFile`, `ExitProcess`, … ) — symbol parity from
   the import table, exactly as the sqlite3 shim does.
3. **Whole-system face**: the guest's own userland (Ubuntu's shell and
   coreutils; Windows `cmd.exe`) on the contract face, checked by diffing
   transcripts against the real systems.

## Rules that still hold
- The face is ours (asm first, HDGL-designed); the guest's binaries are
  the guest's, run as they are, never bundled into our repos (no
  third-party code shipped). As with the C64 face and its ROM, ship the
  face, not their software.
- Plain words: say which level a face is at; a look-alike is not a
  contract face.
- Note: the original design excluded an ELF64/POSIX layer *for the
  substrate itself*. A contract face is a guest-side projection, not the
  substrate's own interface; confirm with Josef before level 2 starts.
- Faces are moiré of the OS, never a hand-off (FACES.md).

## Temple as a face (Josef, 2026-12-20)
- TempleOS may fit as a face almost out of the box: ring 0, one address
  space, HolyC JIT. Stored deduplicated (HDGL-SQL / genome / more analog
  compression); a face, not a guest we boot and then talk to.
- Josef's material: josefkulovany.com/demo/7.10.26 - Alpha Omega/
  (TempleOS-master2.zip = source, hdgl-substrate-boot12..15 - templeos) and
  .../8.7.26 - The Commodore (64)/Faces/ (TempleOS (1).ISO, hdgl-faces:
  face scheduler, one face step per substrate tick, keyed tapes).
- Temple's ring inside Temple is its comm: Josef's `HDGLRing0.HC`
  (layer0_ring in HolyC, I64 pairs, no F64). Review: ladder, ZMul, Lucas,
  GF(4)/GF(9) orders 3/8, floor(100φ) = 161 right; `SignAB(0, b<0)`
  returns +1 (in the 5a² < s² branch return the sign of s); EULER line
  prints constants; check `?:`, `#if`, local array initialisers in HolyC.
- Analog out of Temple: port our HDA driver + modem to HolyC ring 0
  (PCI, MMIO, CORB/RIRB, BDL, snooping: all integer).
- Storage: the 64 GB stick is a substrate resource (dedup store), not a
  Temple filesystem drive.
- Alpine and C64 faces are still watered down (Josef, 2026-12-18).
