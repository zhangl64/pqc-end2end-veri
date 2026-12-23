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

**Update 2026-12-23 (code-repository novelty check).** ~45 GitHub repo/issue/PR searches,
8 GitLab searches, 17 repos opened (refs/notes.md M). No composed SW+RTL PQC proof and no
accelerator-plus-driver proof found, so G1 stands against papers and code. DBLP shows a bot
wall even with the host allowed; Semantic Scholar answered 1 of 7 queries (429). Decisions
folded in: the pilot's HQC proofs are case study B's software side, built on pqc-assay's
functional PKE proofs with credit (our 14 contracts are memory safety only; the earlier
"already proves HQC this way" line was wrong and is corrected); HSPA is first-choice HQC RTL
(Jiafeng Xie confirmed as collaborator). Adams Bridge now has a model of its ML-KEM command
sequence, useful as contract C's interface. New month-1 check K3: SAW installs here.

**Need from advisor**
1. Google Scholar (and DBLP, which also blocks bots) need three manual queries:
   "end-to-end verification post-quantum accelerator", "formally verified Kyber hardware
   software", "instruction-level abstraction cryptographic accelerator firmware".
2. Say when to start (project stays PAUSED).
