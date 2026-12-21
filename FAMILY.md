# The HDGL family: which version of each repo to build from

Josef 2026-12-20: "the version of each may need to be chosen carefully, as both
default and latest are not necessarily best." Never take the GitHub default
branch or the newest branch on trust. Read this first, then check the branch.

## Reference set (his own "Combined Substrate" folder on Windows, 2026-08-05,
## and the set Analog-Substrate-Qemu-Alternative's README says it is built for)
| Repo | Version | Why this one |
|---|---|---|
| hdgl_router64 | v0.4 | the universal, boot-verified kernel; our OS (layers 0-6) came from it |
| HDGL-fabric | v0.2 (default) | digital fabric core, frozen since v0.1/v0.2; glyph layer + hdgl_nic.asm |
| HDGL-fabric | v0.3e / v0.4 for specific items only | v0.3e: H81-BTC-Pro (i217-V) boot chain + NIC fixes (RCTL 0x8802, BAR64); v0.4: fabric_node_agent.mjs, analog radio glyphs |
| HDGL-golden-dome | v0.1 (default) | in the reference set; v0.2 is a deduplicated, organised manifest of the whole family (01 core, 02 radio, 05 H81 line, 06 router64 universal) and the best MAP; v0.0 is the roadmap (speculative) |
| Analog-Substrate-Qemu-Alternative | alpine-metal-0.3 (default) | hosted hdgl_run: universal suite detection (any family member's lattice), lattice shown INSIDE the face as /lattice/slots/N, Alpine with the substrate as an OpenRC service; boots via kexec/qemu (hosted, not a face mechanism for us) |
| hdgl-zero | v0.7 | named by the QEMU-alternative README |

## Also on his Windows PC (not yet read here)
- hdgl_router64_gpu_v3, v4, v5, v8 (Downloads, 2026-08-16/17): newest router64 line, GPU work.
- HDGL-fabric 0.3v2, hdgl_fabric_6.26, hdgl_fabric_compute (Downloads).
- josefkulovany.com/demo/6.26.26 - HDGL Alternative Fabric/ (+ "day 4 combined works").

## What the family says about hardware
- The machine is an Omega graph (census of CPU/memory/PCI), DNA base per node
  (A runtime, C memory, G io, T storage); genome and config derive from it.
- Drivers are families with fallbacks (hdgl_nic.asm: Intel e1000 family incl.
  i217-V + Realtek 8168/8169 + Atheros compat).
- A face sees the substrate as its own resource (QEMU-alternative: /lattice/slots).

## The graph-free fabric (found 2026-12-21; this is the line to follow for hardware)
- hdgl_fabric_6.26 (2026-06-26, hdgl_fabric.asm) and hdgl_fabric_compute (06-28, hdgl_analog.asm, "The hardware is the seed. The field is the computation. The OS is the result.") on josefkulovany.com/demo/6.26.26 - HDGL Alternative Fabric/ (also day 2/3/4 folders: alternative-fabric-hdgl-wire-*, analog_underlay*, hdgl_analog_alpine0..4, analog_processor corpus). No OTYPE_/OMEGA_BASE: hardware folds into genome_fp (phi_fold), lattice seeded from it (slot i = fold(i, gfp, i>>3), slot 127 = gfp), tick from hardware activity, compute placed by resonance (ACCEPT/DEFER/REJECT).
- fabric v0.1-v0.4, 0.3v2, frozen-core, golden-dome v0.0-v0.2 and every router64 (incl. gpu v3-v8, v0.4.4-sql-bootable) still build the Omega graph.
