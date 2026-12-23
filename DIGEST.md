# DIGEST (2026-12-23)

**Status:** PAUSED again. Stage 1 LITERATURE done; slide deck delivered:
https://claude.ai/artifact/6QpTxr6AD928S8xUdKDzWb (13 slides; source in slides/deck-2026-12-23/).
No experiments, no Gate 1.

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

**Review status:** 1-LITERATURE r1, r2, r3 all REVISE, every issue answered (reviews/1-LITERATURE-2026-12-22-r3.md). Three rounds without a pass, so per the rules the stage closes with the items below for you.

**Need from advisor**
0. Your reaction to the direction: ML-KEM + Adams Bridge first, or HQC hardware first to match the pilot?
1. Google Scholar, DBLP and Semantic Scholar could not be searched (Scholar blocks automated
   access, even from your desktop browser; the other two are not on the network allowlist).
   Either allow api.semanticscholar.org and dblp.org in the environment, or run three Scholar
   queries by hand: "end-to-end verification post-quantum accelerator", "formally verified
   Kyber hardware software", "instruction-level abstraction cryptographic accelerator
   firmware". Until then the novelty claim is labelled "not checked in Scholar".
2. Open review items: the reviewer found two close works my searches missed (2015-17 ILA work; Google's Silver Oak, a Coq proof of a SHA-256 driver plus circuit). Both are now credited and the claim is narrowed, but this shows OpenAlex-only search misses workshop/repo work. One deferred analogue (Rosemeyer 2025, binary checked against Ibex RTL).
3. Collaborator RTL (Jiafeng's): still unknown whether it can be used; plan assumes open RTL.
