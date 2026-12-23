# Candidate ideas after stage 1 (2026-12-22), ranked by novelty

Each derives from refs/gap-table.md. Novelty claims are checked against OpenAlex, arXiv and
ePrint only (Google Scholar blocked; see search-log). Not yet a proposal (no Gate 1).

## I1. One contract, two proofs: end-to-end KEM correctness with an RTL accelerator (lead)
- New, for whom (rewritten after review r2): for PQC implementers and HW/SW co-design teams,
  a single composed theorem that a PQC KEM split between C software and an RTL accelerator
  computes FIPS 203, where each accelerator command is specified functionally (NTT, point-wise
  multiply, sampling) and that one specification is both the C proof's assumption and the RTL
  proof's obligation. "First" holds only against OpenAlex, arXiv, ePrint and web search;
  Google Scholar and DBLP were not reachable.
- Closest composed proof: Silver Oak (github.com/project-oak/silveroak, cccfdb4): Coq theorem
  that a RISC-V driver plus a Cava-generated SHA-256 circuit computes SHA-256 (hardware lemmas
  partly Admitted). We differ in: PQC arithmetic vs FIPS 203, existing SystemVerilog RTL,
  existing C library with automated tools.
- Not new (credit): the shared HW/SW abstraction idea (Subramanyan et al. FMCAD'15/TCAD'17,
  https://doi.org/10.1109/FMCAD.2015.7542266, ILA TODAES'18) for AES/SHA accelerators; separate
  software and accelerator proofs in industry (Apple corecrypto, ECC accelerator).
- Gap: G1, G2 (and G5 for the RTL side).
- Closest prior work: Parfait (https://doi.org/10.1145/3694715.3695956) - end-to-end but crypto
  on the CPU, no accelerator, no PQC; 3LA (https://doi.org/10.1145/3639051) - ILA interface for
  ML accelerators, software side validated by simulation; Galapagos
  (https://doi.org/10.1145/3576915.3616603) - OTBN ISA trusted, RTL not proved; FoldNTT
  (https://doi.org/10.48550/arxiv.2609.06412) - RTL arithmetic only, no software.
- Also close: ILA TODAES'18 (https://doi.org/10.1145/3282444, read) proves an AES accelerator
  RTL against an ILA but leaves software out; the Adams Bridge LUBIS report proves blocks and
  the controller FSM with no firmware link.
- Precise difference: one accelerator-command contract C is (a) the CBMC function contract
  that replaces the call in the C proof (correction 12-23: the pilot's 14 HQC contracts are
  memory-safety contracts only, so its vect_mul contract does not say the output is the product;
  the functional slot exists in pqc-assay's SAW proofs, see Revision 2; mlkem-native already has a
  contract-guarded backend slot, bounds only), and (b) the property
  the RTL is proved to refine (SymbiYosys/EBMC with k-induction, unbounded). Assume-guarantee
  composition gives one end-to-end statement, with the interface (MMIO/handshake) in C.
- Target (revised after review r1): ML-KEM via the mlkem-native backend slot + Adams Bridge
  (chipsalliance/adams-bridge, open, Apache-2.0 per its LICENSE file) NTT engine and ABR_CTRL command
  interface; reuse its LUBIS assertion IP as block-level lemmas. CFNTT dropped (Falcon NTT, FSM
  unreleased). Alternatives: ML-DSA-OSH poly unit; HQC (pilot C) + open HQC RTL if one exists
  (open status unchecked).
- Cheapest kill experiments: (1) check whether Adams Bridge parses in open tools (Yosys/
  SymbiYosys, or sv2v first) and prove one ML-KEM NTT command against the contract within
  1 h; if open tools cannot elaborate it, use EBMC or ask about a commercial tool. (2) Check
  the Caliptra firmware/ABR driver repository for any existing proof. (3) Re-check novelty in
  Google Scholar once reachable.

## I2. Seam-bug proofs: handshake/reset/encoding properties caught by the shared contract
- New: formal detection of the boundary bugs that testing found in PQC accelerators
  (Park'26a/b, Giannini'26, our 4 Marian bugs) - a benchmark plus properties.
- Gap: G3. Closest: A-QED (https://doi.org/10.1109/dac18072.2020.9218715) - spec-free
  consistency for accelerators, not crypto, not software; Park'26b
  (https://doi.org/10.48550/arxiv.2611.25339) - one bounded SymbiYosys check, rest testing;
  Marian FV (https://doi.org/10.1145/3770743.3804151) - unbounded datapath proof, scope vs
  handshakes reported in its abstract (exact scope unchecked).
- Kill experiment: re-inject the Marian bugs (ackfix, doneid/fgnt, wid) and check whether the DAC'26 Marian proof
  setup (if public) already fails on them; if yes, I2 is not new for Marian (still new for
  KEM accelerators).
- Can be a component of I1 (validation by known bugs) rather than a separate paper.

## I3. Leakage contracts for command-driven PQC accelerators
- New: a per-command timing-leakage contract (latency and memory trace depend only on public
  inputs) proved on RTL and assumed by the binary CT check of the software.
- Gap: G4. Closest: LeaVe (https://doi.org/10.1145/3576915.3623192) and Granite
  (https://doi.org/10.48550/arxiv.2607.27480) - CPUs only; Xenon
  (https://doi.org/10.1145/3460120.3484810) - RTL CT alone; pilot P5 - binary CT with
  accelerator calls opaque.
- Kill experiment: check whether an open PQC accelerator is already data-oblivious by
  construction (then the contract is trivial) - e.g. run an RTL CT check on the Adams Bridge ML-KEM NTT engine.
- Natural second step after I1 (same contract, leakage half).

## I4. HLS translation validation for PQC accelerators (lowest novelty)
- Verified HLS exists (Vericert, https://doi.org/10.1145/3485494); PQC-specific value only if
  the target RTL is HLS-generated (HQC HLS, ePrint 2022/1425). Kept as fallback.

## Decision
I1 is the lead (highest novelty, directly reuses the pilot). I2 becomes its validation, I3 its
second year. All three go to the advisor in the slide deck for reaction, not as Gate 1.

## Revision 2026-12-23 (advisor: one proposal, two case studies)
Advisor (FEEDBACK, 12-23): "both, one proposal, two case studies ... if ML-KEM's results are
not supportive for our proposed method, HQC would be good enough"; use public designs only.
- Case study A, ML-KEM: mlkem-native (CBMC, backend slot) + Adams Bridge (Apache-2.0).
- Case study B, HQC: pilot HQC v5.1.1 C proofs, whose contracts already isolate vect_mul,
  reed_muller_decode and reed_solomon_decode, + public RTL for exactly those blocks:
  HSPA sparse multiplier (MIT, VHDL) and caslab pqc-hqc-hardware RM/RS decoders (GPL-3.0,
  Verilog). Caveat: the RTL follows round-4 HQC; block arithmetic is unchanged in our reading
  of the parameters (n = 17669 for HQC-1 matches) but must be checked per block in month 1.
- Fallback rule (fixed now): ML-KEM counts as supportive if (K1) by end of month 1 open tools
  prove one Adams Bridge NTT command against its contract, unbounded, in under 1 h, and (D)
  by end of month 5 at least one command is refined on RTL and its contract is used in the
  mlkem-native CBMC proof. If K1 or D fails, case study A stops and HQC becomes the only case
  study from the next month; the remaining months move to B.

## Revision 2, 2026-12-23 (code-repository novelty check; advisor decisions)
Advisor (12-23, via coordinator): the pilot's HQC proofs move into this project as case study
B's software side (no separate HQC paper); Jiafeng Xie (Villanova), a contributor to HSPA, is the
advisor's SaTC 2.0 collaborator. Handoff: /mnt/project-files/pqc-verif-agent/hqc-to-end2end-2026-12-23.md.
- Code-repository check (refs/notes.md section M, refs/search-log.md round 6): no repository
  found that composes a PQC software proof with a proof of PQC accelerator RTL, nor one that
  proves an accelerator together with its driver or firmware. G1 stands, now checked against
  papers and code. Still unchecked: Google Scholar, DBLP (bot wall), most Semantic Scholar queries.
- Software side, ML-KEM: Nativity (HOL Light) proves mlkem-native v2.1.0 machine code for the
  API functions against FIPS 203; Apple corecrypto (SAW) proves its own ML-KEM C. Both are
  CPU-only. They raise the bar: case study A's software proof should reuse mlkem-native's CBMC
  contracts and say that functional correctness of the software parts is Nativity's, not ours.
- Software side, HQC: functional chain = pqc-assay (SAW+Isabelle, v5.1.0: PKE keygen/encrypt/
  decrypt given a functional vect_mul spec, and vect_mul = product mod x^n-1) + pilot (CBMC,
  v5.1.1: KEM keygen/encaps/decaps vs spec v5.1 with PKE abstract; whole-KEM memory safety).
  pqc-assay's `vect_mul_spec` is exactly the slot the accelerator contract fills. Plan: build on
  pqc-assay with credit (handoff choice 1), after checking that SAW can be installed (downloads
  blocked in the cloud container) and fixing one release (v5.1.0 vs v5.1.1; gf2x.c identical).
  Fallback: add a functional vect_mul contract in CBMC ourselves (choice 2).
- Hardware side, HQC: HSPA (MIT) is the first choice for the multiplier; the license and
  round-5 parameter fit are checked in month 1. caslab RM/RS decoders stay optional (GPL-3.0).
- Hardware side, ML-KEM: Adams Bridge (main ef36ef9) now has a SystemC-style model of the
  ML-KEM controller sequence (formal/fv_abr_ctrl/model/mlkem.h, 1092 lines, comments cite
  FIPS 203 steps) from which ~10.6k lines of induction assertions are generated. It models the
  order of commands and addresses, not the values, and has no firmware link. Use: it is a
  ready-made command-level interface for contract C, which narrows case study A's
  RTL work; it does not close G1.
- Novelty claim, restated: first proof that joins a PQC scheme's software proof and its
  accelerator's RTL proof through one shared functional contract, with the driver/MMIO code in
  the proof. The C proofs and the RTL block proofs are building blocks, credited, not claims.
