# DIGEST (2026-12-23)

**Status:** stage 1 LITERATURE, resumed by the advisor for this stage only. After the slides
the project returns to PAUSED (no experiments, no Gate 1).

**Progress**
- Direct + analogous review: 68 OpenAlex queries, 11 capped + 13 uncapped citation walks,
  closest papers read in full (Parfait, Knox, Galapagos, Granite, ILA TODAES'18, FoldNTT, Park
  2026a/b, Adams Bridge formal report). Files: refs/notes.md, gap-table.md, analogues.md,
  ideas.md, search-log.md, raw/.
- Gap (narrowed twice by review): no composed theorem that a PQC KEM split between C software
  and an RTL accelerator computes FIPS 203, with one functional per-command spec used by both
  proofs. The shared-abstraction idea itself exists since 2015 (ILA, AES/SHA accelerators);
  industrial PQC proofs (Apple corecrypto) are software-only; Adams Bridge has block-level RTL
  proofs without a software link.
- Lead idea I1: ML-KEM via mlkem-native's contract-guarded backend slot + Adams Bridge NTT
  engine and controller; I2 seam-bug validation; I3 accelerator leakage contracts.

**Failures / corrections**
- CFNTT was wrongly filed as ML-KEM (it is Falcon); dropped as a target.
- First walks were capped at 40/25 hits without saying so; redone uncapped.
- Exact first-round WebSearch strings were not recorded.

**Decisions I made:** I1 lead with Adams Bridge as target (open, Apache-2.0, ML-KEM mode).

**Review status:** 1-LITERATURE r1 revise (answered), r2 revise (answered), r3 pending.

**Need from advisor**
1. Google Scholar, DBLP and Semantic Scholar could not be searched (Scholar blocks automated
   access, even from your desktop browser; the other two are not on the network allowlist).
   Either allow api.semanticscholar.org and dblp.org in the environment, or run three Scholar
   queries by hand: "end-to-end verification post-quantum accelerator", "formally verified
   Kyber hardware software", "instruction-level abstraction cryptographic accelerator
   firmware". Until then the novelty claim is labelled "not checked in Scholar".
2. Collaborator RTL (Jiafeng's): still unknown whether it can be used; plan assumes open RTL.
