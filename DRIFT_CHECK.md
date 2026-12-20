# Drift check — Claude's own scratchpad (read at the START of every turn, update at the END)

Josef, 2026-12-20: "your context window waxing and waning to create drift
DEMANDS you upkeep YOUR OWN playbook ... that's YOUR scratchpad, USE IT."
This playbook is the worker's working memory, not something Josef has to
publish. Keep it current every turn; he may pull it when he wants.

Where it lives (persistent, survives container restarts):
`/mnt/project-files/hdgl-substrate-rf/git/HDGL-Substrate-RF-playbook.git`
(mirror; work in a clone, push back to the mirror at the end of each turn).
Same for the OS: `.../git/HDGL-Substrate-RF.git`.

## Before acting, answer each (one line each, honestly)
1. Is any face being handed off, chain-loaded, "summoned", or put "beside"
   the substrate / on another core? → stop (FACES.md: one body, one core).
2. Is any channel a mailbox / shared-memory drop / traditional protocol where
   our analog ladder link could carry it? → use the ladder link (or name the
   stepping stone and its removal).
3. Am I saying "X can't, because it lacks a driver" about something we
   already built and could port? → port it.
4. Analog over digital? Is anything digital described as analog?
5. Language: HDGL > asm > C > else. Any new Python? → no.
6. Third-party anything? → no.
7. Does this consolidate (fold into an existing layer) or add a layer?
8. Is Josef still waiting on a bench pain we promised to remove
   (Rufus re-flashing → Overlord hatch)?
9. Versions never overwrite: new name, own folder/branch/tag.
10. Did I update BACKLOG.md and LESSONS.md this turn?
11. Is it hardware agnostic? Does anything tie the design (not just one driver/backend)
    to one vendor's CPU or chip, or let a face touch real hardware? (FACES.md, HDGL-fabric)

## Promises outstanding (don't let these fall off)
- Overlord Ethernet hatch inside the OS, so Josef stops re-flashing USB
  sticks with Rufus: push new payloads over Ethernet, sealed with his key,
  removable for the immutable close-up. (Promised 2026-12-18; BUILT in
  gate6b 2026-12-20, BIOS disk path proven in QEMU; network side awaits the
  H81; NOT yet sealed with his key — next. First H81 try of gate6b: no
  ping reply, `overlord` would not re-open; gate6c fixes both candidates
  and shows frame/link state on screen. DONE 2026-12-20 with gate6d:
  install over Ethernet 8 (1 MB in 4 s, verified, remote reboot, back in 30 s).
  Still owed: SEAL with his key.)
- TempleOS as a true face (no hand-off), its own ring as its comm.
- Synesthesia: route-agnostic transport over every bench route.
- USB stick as substrate resource: deduplicated immutable face image +
  private sessions that survive restarts.
- Full-expressiveness C64 and Alpine faces.
