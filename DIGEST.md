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

**Update 2026-12-23 (advisor answers):** one proposal, two case studies. A: ML-KEM
(mlkem-native + Adams Bridge, Apache-2.0). B: HQC (pilot C proofs + HSPA multiplier, MIT,
VHDL; Yale pqc-hqc-hardware RM/RS decoders, GPL-3.0, Verilog). Fallback rule fixed in
refs/ideas.md: if K1 (month 1) or decision D (month 5) fails for ML-KEM, HQC only. Plan now
15 months (estimated). Round-5 novelty searches (OpenAlex + web): still no composed PQC proof.

**Need from advisor**
1. Allow dblp.org and api.semanticscholar.org in the environment; Google Scholar still
   needs three manual queries: "end-to-end verification post-quantum accelerator",
   "formally verified Kyber hardware software", "instruction-level abstraction
   cryptographic accelerator firmware".
2. Confirm whether HSPA's Jiafeng Xie (Villanova) is your collaborator (plan does not depend
   on it).
3. Say when to start (project stays PAUSED).
