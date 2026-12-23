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
  that replaces the call in the C proof (the pilot already proves HQC this way with 14
  contracts; mlkem-native already has a contract-guarded backend slot), and (b) the property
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
