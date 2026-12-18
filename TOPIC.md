# Topic: end-to-end software-hardware verification of PQC implementations

Status: PAUSED (initial plan, 2026-12-18). Resume after the software-verification pilot
(zhangl64/pqc-verif-agent) finishes. This file is written as a research proposal: research
problems, proposed methodology, preliminary observations from the pilot, and the plan.

Labels used below: [pilot-log] = machine-checked verdict whose log is in the pilot repo
(re-read, not re-run, on 2026-12-18); [tested] = test run; [inspection] = code reading, not
machine-checked; [reported] = claim from another paper; (not read in full) = only the
abstract or record was read. Nothing here is a result of this project yet.

## 0. Context

- Parent project: zhangl64/pqc-verif-agent (code-level verification of HQC's C
  implementation with CBMC). Sibling: zhangl64/pqc-perf-accel (software performance).
- Program context: groundwork for an NSF SaTC 2.0 proposal with a hardware-acceleration
  collaborator (Jiafeng: PQC hardware accelerators). Division of work assumed here: the
  collaborator brings accelerator designs (RTL/FPGA); this project brings software
  verification, HW/SW co-design and the end-to-end argument.
- Constraints: no hardware boards (advisor, 2026-12-18), so everything is formal
  verification or simulation; one CPU workstation; open-source tools preferred; no single
  run over 12 h.

## 1. Research problems

PQC is increasingly deployed as software that calls a hardware accelerator (an NTT or
polynomial-multiplication core, a Keccak core, a sampler) through a driver or firmware. The
verified-crypto literature proves either the software or a hardware block, each against its
own specification. Nobody proves that the two agree.

- RP1. One specification across the boundary. Can a software proof (KEM layer, decaps) and
  a hardware proof (accelerator RTL) be stated against one shared, executable model of the
  accelerator's interface, so that composing them gives a single end-to-end theorem about
  the deployed system, as Erbsen et al. did for a simple embedded system and a
  cryptographic server ([Erbsen 2021](https://doi.org/10.1145/3453483.3454065),
  [Erbsen 2024](https://doi.org/10.1145/3656446), both not read in full), but for a PQC
  KEM with a real accelerator?
- RP2. Interface bugs. Which bugs live exactly at the HW/SW seam (data layout and
  bit-ordering, Montgomery or scaling conventions, coefficient ranges, buffer sizes, command
  sequencing), and does a shared interface model catch them? Evidence they exist: FoldNTT
  reports that the released CFNTT accelerator's inverse NTT omits a per-stage halving and
  returns 2^10 times the expected result [reported]
  ([Kamba 2026](https://doi.org/10.48550/arxiv.2609.06412), not read in full); 3LA found an
  unknown flaw in a published accelerator by end-to-end testing through a formal SW/HW
  interface ([Huang 2024](https://doi.org/10.1145/3639051), not read in full).
- RP3. Leakage across the boundary. Constant-time C does not stay constant-time once part
  of the work moves into an accelerator whose latency may depend on data. What is the right
  leakage contract for a PQC accelerator, and can software CT proofs be composed with RTL
  CT or masking proofs? Building blocks exist separately: HW/SW leakage contracts for CPUs
  ([Guarnieri 2021](https://doi.org/10.1109/sp40001.2021.00036); Granite,
  [Lau 2026](https://doi.org/10.48550/arxiv.2607.27480)), RTL constant-time verification
  (Xenon, [v. Gleissenthall 2021](https://doi.org/10.1145/3460120.3484810)), masked HW/SW
  verification (aLEAKator, [Amiot 2026](https://doi.org/10.46586/tches.v2026.i2.132-166);
  masked NTT hardware, [Iskander 2026a](https://doi.org/10.48550/arxiv.2604.15249),
  [Iskander 2026b](https://doi.org/10.48550/arxiv.2604.20793)), all not read in full.
- RP4. Co-design moves the verification target. When the partition between software and
  hardware changes (a kernel moved to HLS-generated hardware, an accelerator shared between
  ML-KEM and HQC), how much of the existing proof survives? Examples: HQC hardware built by
  high-level synthesis ([Aguilar Melchor 2023](https://doi.org/10.1007/978-3-031-29689-5_4),
  ePrint https://eprint.iacr.org/2022/1425, abstract only: no formal check of the HLS output
  mentioned there), an HQC HW/SW co-design
  ([Schöffel 2022](https://doi.org/10.1109/wf-iot54382.2022.10152031)), and PHOENIX, which
  shares one coprocessor between ML-KEM and HQC by replacing HQC's Karatsuba multiplication
  with an additive FFT ([Ras 2026](https://doi.org/10.46586/tches.v2026.i3.1228-1255)), all
  not read in full.

## 2. Proposed methodology

The method extends the pilot's (which extends the advisor's Shor-oracle paper): state the
intended semantics, make preconditions explicit, derive proof obligations, discharge them
mechanically, report mismatches as findings.

- M1. Interface specification. Write the accelerator's semantics once, as an executable
  instruction-level model in the style of ILA
  ([Huang 2018](https://doi.org/10.1145/3282444), not read in full): commands, state,
  data layout, preconditions on inputs (coefficient ranges, lengths), and a leakage clause
  (what timing or trace the interface may reveal). The model is the only thing the two
  sides share.
- M2. Software side. Reuse the pilot's harnesses. In the pilot, the PKE, hashes and XOF are
  uninterpreted functions with recorded inputs (stubs U1-U7 in pilot
  proofs/ASSUMPTIONS.md). Replace the stub for the offloaded kernel (for HQC:
  `vect_mul`/polynomial multiplication; for ML-KEM: NTT and base multiplication) by the M1
  model plus the driver code that talks to it, and prove the KEM-level properties again.
  Tool: CBMC first (already working in the pilot).
- M3. Hardware side. Prove that the RTL refines the M1 model: bounded and k-induction model
  checking with open tools (Yosys/SymbiYosys or EBMC), and arithmetic blocks with SMT, as
  FoldNTT reports doing (not read in full). For HLS-generated hardware, a second route is
  translation validation from the C source to RTL
  ([Leung 2015](https://doi.org/10.1109/memcod.2015.7340466); verified HLS, Vericert,
  [Herklotz 2021](https://doi.org/10.1145/3485494), both not read in full).
- M4. Composition. Glue M2 and M3 with an assume-guarantee argument over the M1 model, and
  state the trusted base explicitly (tools, models, unmodelled bus or DMA behaviour).
  Bounded C-plus-Verilog co-verification with HW-CBMC on an IBM accelerator is the closest
  tool precedent ([Mukherjee 2017](https://doi.org/10.1145/3061639.3062253), not read in
  full); foundational Coq stacks (Kami,
  [Choi 2017](https://doi.org/10.1145/3110268); Erbsen 2021/2024) are the high-assurance
  end, likely too costly for a first result.
- M5. Leakage. Extend M1 with a leakage contract; check the RTL against it (Xenon-style
  relational checking) and the software against the contract's observations.
- M6. Validation. Every proof must fail on known bugs: pilot bugs (CVE-2024-54137, the
  AVX2 `toom_3_mult` out-of-bounds read), injected HW/SW seam mutants (wrong bit order,
  missing scaling, off-by-one length), and published accelerator bugs such as the CFNTT
  inverse scaling if that RTL is public.

Candidate targets (to be pinned when the project resumes; public availability of each RTL
is not yet checked):
- T1 HQC: the pilot's C target (gitlab.com/pqc-hqc/hqc v5.1.1, 0b97cb0) plus an HQC
  polynomial-multiplication accelerator (HLS design, HW/SW co-design or PHOENIX), so the
  software proof is reused directly.
- T2 ML-KEM / ML-DSA: an open industrial accelerator, Adams Bridge
  ([Bisheh-Niasar 2026](https://doi.org/10.1109/paine71115.2026.11820003), not read in
  full), or OpenTitan's OTBN with its PQC extensions
  ([Niederhagen 2026](https://doi.org/10.46586/tches.v2026.i2.495-519), not read in full),
  with mlkem-native or the OTBN software as the software side.
- T3 The collaborator's accelerators (e.g. lightweight ring-LWE-type designs,
  [He 2023](https://doi.org/10.1145/3569457), not read in full), under terms the
  collaborator sets.

## 3. Preliminary observations from the pilot (as of 2026-12-18)

- O1 The abstraction boundary already exists. The pilot proves the HQC v5.1.1 KEM layer
  (keygen and decaps, HQC-1) with the PKE, hashes and XOF abstract: 0 of 1158 checks failed
  [pilot-log: proofs/hqc-upstream-kem/logs/v511.log.gz]; three KEM-layer mutants fail
  (1, 2 and 5 failed checks) [pilot-log: M1-M3]. The stubs are exactly where an accelerator
  would sit, so M2 is an extension, not a rewrite.
- O2 Platform-specific code needs explicit, trusted models. CBMC detected the v5.1.0 AVX2
  `toom_3_mult` out-of-bounds read only after the AVX2 load intrinsic got a hand-written
  model; with it, v5.1.0 fails and v5.1.1 passes 0 of 693 checks [pilot-log:
  proofs/hqc-avx2-toom/logs]. ASan with one random input did not detect the bug [tested, one
  input per parameter set]. An accelerator's semantics will be the same kind of trusted
  model, which is why M1 must be validated on both sides (M3, M6).
  Unchecked: the AVX2 probe used one all-zero input, not nondeterministic inputs (pilot
  ASSUMPTIONS T1), so "passes for all inputs" is not yet shown.
- O3 Known bugs sit at layer seams: CVE-2024-54137 (decaps accepted any ciphertext) is a
  KEM-layer wiring bug; the pilot's harness fails on the pre-fix PQClean code (4 of 726
  failed) and passes on the fix (0 of 726) [pilot-log: proofs/hqc-pqclean-kem/logs]. This
  supports RP2's premise that seams are where bugs hide, though one CVE is not a trend.
- O4 C-level constant-time evidence does not survive compilation: HQC v5.1.1's CT fixes are
  compiler barriers, per the pilot's reading of the patch [inspection]. This motivates RP3:
  leakage has to be argued below the C level, and with hardware in the loop, below the ISA.
- O5 Specification access is a real risk: the pilot has not opened the HQC spec PDF
  (hosts blocked) and states properties against the code's doc comments; FIPS 207 for HQC
  may change the KEM layer. An end-to-end project needs a pinned, readable spec.
- O6 Cost: the KEM-layer proof takes about 11 minutes; four CBMC jobs in parallel ran out
  of 15 GB memory [pilot notebook, not re-run]. Adding an accelerator model will raise
  cost; contracts per function (as in mlkem-native) are the planned mitigation.
- Open on the pilot side (flagged, not checked here): Gate 1 merged but no independent
  review has run yet; properties P2 to P5 not yet attempted; Google Scholar novelty check
  still pending.

## 4. Light literature scan and gaps (2026-12-18)

A light scan only (OpenAlex, about 30 queries, plus one web search; log in
refs/search-log.md, list in refs/seed-papers.md). Abstracts only; no paper read in full.

| Line of work | Covers | Leaves open (from abstracts) |
|---|---|---|
| Verified PQC software (Kyber Episode IV, [Almeida 2023](https://doi.org/10.46586/tches.v2023.i3.164-193); pilot) | C/Jasmin code vs spec | no hardware |
| Cross-ISA verified crypto incl. a special-purpose accelerator (Galápagos, [Zhou 2023](https://doi.org/10.1145/3576915.3616603)) | assembly on OTBN, MSP430, RISC-V | accelerator RTL itself; PQC |
| Integration verification across SW and HW (Erbsen 2021, 2024) | app, driver, compiler, RISC-V core in Coq; ECC server | PQC, accelerators |
| Accelerator SW/HW interface (ILA, 3LA) | formal accelerator interface; end-to-end testing | crypto, leakage, proofs of the software |
| Formally checked PQC RTL (FoldNTT; Iskander 2026a, 2026b) | NTT arithmetic; first-order masking | the software that uses the core |
| HW/SW leakage contracts (Guarnieri 2021, Granite 2026, Xenon 2021) | CPUs, RTL CT | accelerators with PQC workloads |
| PQC HW/SW co-design (RISQ-V, [Fritzmann 2020](https://doi.org/10.46586/tches.v2020.i4.239-280); [Wang 2024](https://doi.org/10.46586/tches.v2024.i3.99-135); HQC HLS; PHOENIX) | performance | any verification |

Working gap (to be confirmed by a full review): no work found that proves a PQC KEM or
signature implementation end to end across a software stack and a hardware accelerator
against one shared specification, nor one that composes software CT with an accelerator
leakage contract. Survey for orientation: [Barbosa 2021](https://doi.org/10.1109/sp40001.2021.00008)
(not read in full).

## 5. Candidate ideas (unranked; novelty check owed at resume)

- I1 Verified HQC offload: the pilot's KEM proof with polynomial multiplication offloaded
  through an M1 model, plus an RTL-refines-model proof for one HQC multiplier; validate with
  seam mutants. Closest prior: Galápagos (accelerator assembly, not RTL), Erbsen 2021 (no
  PQC).
- I2 Leakage contract for PQC accelerators: define, check RTL against it, compose with
  software CT. Closest prior: Guarnieri 2021 / Granite (CPUs, not accelerators).
- I3 Translation validation of HLS-generated PQC hardware against the verified C source.
  Closest prior: Leung 2015, Vericert (no crypto); HQC HLS (no verification).
- I4 Verifying a crypto-agile shared datapath (ML-KEM and HQC on one coprocessor).
  Closest prior: PHOENIX (design and performance only).

## 6. Future research plan (after resume)

1. LITERATURE (2 to 3 sessions): full direct and analogous review, Google Scholar
   included; confirm or kill the gap in section 4; check which accelerator RTL is public.
2. IDEATION: rank I1 to I4 (or replacements) novelty first; kill experiments, e.g. for I1:
   get one public HQC or NTT RTL through SymbiYosys/EBMC at all, and re-run the pilot's
   KEM proof with one stub replaced by an interface model.
3. PROPOSAL and Gate 1 as in CLAUDE.md, with the pinned C and RTL commits.
4. For the NSF SaTC 2.0 proposal: section 1 gives the research thrusts (RP1 to RP4),
   section 2 the methods, section 3 the preliminary results (all from the pilot, labelled).

Resume conditions: the pilot reaches at least Gate 2 (results sign-off) or the advisor says
so in FEEDBACK.md.

## 7. Questions for the advisor (no answer needed while paused)

- Which accelerator designs can the collaborator share, as RTL or HLS source, and under
  what terms (public repo or private)?
- Preferred first target: HQC (reuses the pilot directly) or ML-KEM (larger hardware
  literature and open industrial RTL)?
- Hardware tools you or the collaborator can run and evaluate (e.g. SymbiYosys, Jasper,
  Vivado HLS).

## Parent project
zhangl64/pqc-verif-agent
