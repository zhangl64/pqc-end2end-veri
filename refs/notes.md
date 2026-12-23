# Per-paper notes (stage 1, 2026-12-22)

Each note: what was verified, tool, level, what was left out. "Read" = full text in front of
me; "abstract" = OpenAlex/arXiv abstract only (not read in full). Levels: design proof, spec,
source (C), assembly, binary, RTL, netlist, HW/SW interface.

## A. Closest end-to-end work (software + hardware in one proof)

**Parfait** - Athalye et al., SOSP 2024, https://doi.org/10.1145/3694715.3695956 (read, author copy).
Verified: HSM apps (ECDSA signing, password hasher) from F*/Low* spec through C, CompCert to
RISC-V, to a cycle-level Verilog SoC (Ibex, PicoRV32); information-preserving refinement
(IPR) gives functional correctness plus no leakage over digital I/O timing. Tools: Coq,
Knox2 framework, Rosette for the circuit step. Level: spec to RTL. Left out: crypto
accelerators (crypto runs as CPU software), power/EM, PQC; ECDSA proof costs up to ~100
core-hours, one circuit + one firmware image at a time.

**Knox** - Athalye, Kaashoek, Zeldovich, OSDI 2022,
https://www.usenix.org/conference/osdi22/presentation/athalye (read).
Verified: HSMs (PIN backup, password hashing, TOTP) on PicoRV32 with SHA-256/SHA-1 hardware
cores; spec to RTL, monolithic symbolic circuit execution. Left out: public-key crypto (authors
say the arithmetic does not scale), PQC, accelerator-level abstraction.

**Erbsen et al.** - PLDI 2021, https://doi.org/10.1145/3453483.3454065 (abstract) and the
cryptographic server, PLDI 2024, https://doi.org/10.1145/3656446 (abstract).
Verified in Coq: application + driver + compiler (Bedrock2) + RISC-V processor (Kami) into one
theorem; ECC (X25519) server. Left out: accelerators, PQC, leakage beyond the processor model.

**Granite** - Lau, Erbsen, Chlipala, arXiv 2026, https://doi.org/10.48550/arxiv.2607.27480 (read).
Verified: RTL processor satisfies an ISA leakage contract; CT software composed with it into a
single Rocq theorem. The processor is pipelined with speculation, interrupts and I/O
(corrected after review r1; earlier note said "minimal"). Left out: accelerators, PQC.

**Galapagos** - Zhou et al., CCS 2023, https://doi.org/10.1145/3576915.3616603 (read).
Verified: assembly crypto (RSA, Falcon verify) for OTBN, MSP430, RISC-V in Dafny/Vale. Level:
assembly against trusted ISA semantics. Left out: the OTBN RTL (ISA semantics trusted, not
proved against hardware); KEMs.

**The Last Yard** - Haselwarter et al., CPP 2024, https://doi.org/10.1145/3636501.3636961
(abstract). End-to-end for high-speed crypto software; no hardware.

## B. Accelerator HW/SW interface specification

**ILA** - Huang et al., TODAES 2018, https://doi.org/10.1145/3282444 (read, arXiv
1801.01114v2). Accelerator "instructions" as the HW/SW interface spec; RTL checked against
ILA with JasperGold/CBMC (some unbounded, some BMC-to-latency). Case studies include an AES
accelerator (Fig. 1), RBM, Gaussian blur and RISC-V Rocket. The paper states its focus is
hardware-vs-ILA verification; software co-verification is left to earlier/other work. So ILA
already covers "interface spec for a crypto accelerator, RTL proved against it" for AES; not
covered: public-key/PQC arithmetic, and a software proof that consumes the same spec.
The DAC 2018 paper (below) co-verifies concurrent firmware security properties against ILA
models on a secure-boot SoC (abstract per review r1; PDF host blocked here). Related: ILA for firmware security, DAC 2018,
https://doi.org/10.1109/dac.2018.8465794; ILAng, TACAS 2019, https://doi.org/10.1007/978-3-030-17462-0_21;
Generalizing the ISA to the ILA, DAC 2023, https://doi.org/10.1109/dac56929.2023.10247894;
SoC protocol verification with ILA, TODAES 2023, https://doi.org/10.1145/3610292 (all abstract).

**3LA** - Huang et al., TODAES 2024, https://doi.org/10.1145/3639051 (abstract). Application-
level validation of ML accelerators via an ILA interface; compiler mapping checked by
simulation/co-simulation, found a design flaw. Left out: proofs of the whole stack; crypto.

**TensorLift** - arXiv 2026, https://doi.org/10.48550/arxiv.2604.13523 (abstract): extracts
tensor-level ISA semantics from accelerator RTL. **BOLT** - arXiv 2609.30651,
https://doi.org/10.48550/arxiv.2609.30651 (abstract): verifies compiler-to-accelerator mapping
for ML accelerators.

**A-QED** - Singh et al., DAC 2020, https://doi.org/10.1109/dac18072.2020.9218715 (abstract):
self-consistency (functional consistency) checks of accelerators by BMC, no spec needed.
Scaling: FMCAD 2021, https://doi.org/10.34727/2021/isbn.978-3-85448-046-4_12; G-QED, DAC 2023,
https://doi.org/10.1109/dac56929.2023.10247903. Left out: software, functional correctness
against a spec (consistency only), crypto.

**HW-CBMC co-verification** - Mukherjee et al., DAC 2017,
https://doi.org/10.1145/3061639.3062253 (abstract): firmware C + Verilog in one bounded model;
path-based symbolic execution variant, https://doi.org/10.48550/arxiv.2001.01324. Bounded only;
toy-to-medium designs; no crypto accelerator. ACCESS (DAC 2019,
https://doi.org/10.1145/3316781.3317756) and HIVE (TCAD 2024,
https://doi.org/10.1109/tcad.2024.3383961): HW/FW co-equivalence and scenario decomposition
(abstract).

**Efeu** - Schwyn et al., EuroSys 2025, https://doi.org/10.1145/3689031.3696093 (abstract):
verified hybrid HW/SW I2C drivers with a movable split. **VRASED** - De Oliveira Nunes et al.,
USENIX Security 2019, https://www.usenix.org/conference/usenixsecurity19/presentation/de-oliveira-nunes
(abstract): verified HW/SW co-design for attestation (HMAC in SW, monitor in HW).

**Casas et al.** - DAC 2023, https://doi.org/10.1109/dac56929.2023.10247836 (abstract):
FHE compute-engine datapath (NTT) verified against an ISA-level spec. Closest analogue for
lattice-arithmetic accelerators; no software composition reported in the abstract.

## C. PQC hardware verification

**FoldNTT** - arXiv 2026, https://doi.org/10.48550/arxiv.2609.06412 (read). Scheme: Falcon /
FN-DSA NTT (q = 12289), NOT ML-KEM (corrected after review r1). Proved NTT arithmetic (SMT +
SymbiYosys); found the CFNTT inverse bug INTT(NTT(x)) = 2^10 x, reported upstream
(github.com/xiang-rc/cfntt_ref issue #7). CFNTT itself is a Falcon-style N = 1024, 14-bit-q
design whose control FSM was never released (issue #4), so it is not a usable ML-KEM target.
The composed transform is checked only by simulation ("beyond bounded model checking"). No
software side.

**Adams Bridge formal verification report (LUBIS EDA)** - github.com/chipsalliance/adams-bridge,
formal/ABR_v3.0_Verification_Report.md, main at ef36ef9 (read 2026-12-22; missed by the
logged search, found by review r1). Block-level SystemVerilog-assertion proofs for 19 blocks
(1724 assertions, 569 assumptions, >38.7k lines of assertion IP), including NTT butterflies,
NTT control (CT/GS for ML-KEM and ML-DSA, point-wise ops), NTT_TOP, SHA3/Keccak, samplers,
SKDECODE, and the controller ABR_CTRL incl. its KeyVault interface FSM ("no new command after
a KV read error until zeroize", "secret not leaked to API"). Commercial flow; the report says
some proofs stayed inconclusive and were closed by bound review, abstractions (initial-value,
counter, signal cutting, parameter reduction) or simulation. Properties are per block (range
checks, control sequencing, connectivity, a C/C++ reference model for the butterfly); the
report states no whole-NTT functional equality, and no composition with the Caliptra firmware
or any C library. Reported bugs: 0.

**QANARY** - Iskander and Kirah, arXiv 2604.18717, https://doi.org/10.48550/arxiv.2604.18717
(abstract, per review r1): masking-related checks over 30 Adams Bridge modules. Masking only.

**Trieu, Formally Verified NTT** - CiC 2026, https://doi.org/10.62056/ahbn-4tw9 (abstract;
full text blocked by robots). Rocq proof of NTT algorithms/software.

**Hwang et al.** - TCHES 2022, https://doi.org/10.46586/tches.v2022.i4.718-750 (abstract):
CryptoLine-verified NTT multiplication assembly for Kyber/Saber/NTRU. Software only.

**Masked NTT hardware** - Iskander and Kirah, arXiv 2026: structural dependency analysis
(Adams Bridge), https://doi.org/10.48550/arxiv.2604.15249; fresh masking composability in
Lean 4, https://doi.org/10.48550/arxiv.2604.20793 (both abstract). Masking (probing security)
of HW blocks only. **aLEAKator** - TCHES 2026, https://doi.org/10.46586/tches.v2026.i2.132-166
(abstract): mixed HW/SW masking verification by simulation of HDL. **Gigerl et al.** - ePrint
2022/849, https://eprint.iacr.org/2022/849 (abstract): arithmetic masking verification.

**Marian FV** - Fahrni et al., DAC 2026, https://doi.org/10.1145/3770743.3804151 (abstract;
ACM PDF unreadable). Unbounded proof of the Zvk vector-crypto implementation using invariants,
found a spec flaw. Review r1 reports the abstract mentions handshake invariants; whether those
cover the exact paths of the perf project's bugs is still unchecked (full text needed).

**Data-oblivious HW / RTL constant time** - Xenon, CCS 2021, https://doi.org/10.1145/3460120.3484810;
Deutschmann et al., TCAD 2024, https://doi.org/10.1109/tcad.2024.3374249 (abstract). RTL
only, no composition with software.

## D. Leakage contracts (HW/SW)

Guarnieri et al., S&P 2021, https://doi.org/10.1109/sp40001.2021.00036; LeaVe, CCS 2023,
https://doi.org/10.1145/3576915.3623192; contract synthesis, DATE 2024,
https://doi.org/10.23919/date58400.2024.10546681 and CCS 2025,
https://doi.org/10.1145/3719027.3765148; transitions and glitches, TCHES 2024,
https://doi.org/10.46586/tches.v2024.i4.110-132; axiomatic contracts, ISCA 2022,
https://doi.org/10.1145/3470496.3527412; Contract Shadow Logic, ASPLOS 2025,
https://doi.org/10.1145/3669940.3707243; Pantomime, 2026, https://doi.org/10.1145/3808340
(all abstract). All target CPUs (pipelines, speculation); none defines a contract for a
command-driven crypto accelerator.

## E. Seam bugs (evidence that the HW/SW boundary breaks)

Note on Park'26a/b: both describe an accelerator written largely by LLM agents, so they show
that such seam bugs exist, not how often they occur in human-designed accelerators.

**Park et al. 2026a** - arXiv, https://doi.org/10.48550/arxiv.2609.04058 (read). ML-DSA/ML-KEM
HSM on FPGA: norm check outran BRAM latency (passed all KATs; seen at reject-loop iteration
5); stale HSM_CMD survived soft reset; host waited for Verify bytes the RTL never emits; tr
encoding mismatch (1952-B vs 3104-B pk); Verify FSM state retained; keywrap truncation on
TLAST. Found by testing; no formal methods.

**Park et al. 2026b** - arXiv, https://doi.org/10.48550/arxiv.2611.25339 (read). Simulation
gates kill 76% of 399 netlist mutants (decaps 48-74%); missing ML-DSA reject checks, DRBG and
key wrap sharing a hash core, zeroed ROM, no DMA output; a SymbiYosys bounded check found the
custody collision.

**Giannini et al. 2026** - ETECOM, https://doi.org/10.1109/etecom71863.2026.11811315
(abstract). Verilator end-to-end framework for the CRYPHTOR ML-KEM/ML-DSA accelerator with
PQClean; adapters reconcile coefficient representation, operand order, DMA packing. Testing only.

**Marian (perf project, this lab)** - four bug fixes in the vector unit named ackfix, doneid,
fgnt (replaces doneid's one-line fix) and wid (pqc-perf-accel PROPOSAL.md 14.2 at commit
f1cf82b, "pending approval" there). Caveats from that source: only the ackfix/doneid class was
seen on unmodified upstream (hangs in 32/1600 unit stress runs); wid and fgnt were found on the
project's own integration and confirmed on patched variants, not on unmodified upstream.
Simulation only; measured here by another agent, not re-run for this note. HardFails, arXiv 2018, https://doi.org/10.48550/arxiv.1812.00197.

## F. Verified PQC software (our side)

Episode IV, TCHES 2023, https://doi.org/10.46586/tches.v2023.i3.164-193; Episode V, CRYPTO
2024, https://doi.org/10.1007/978-3-031-68379-4_12 (abstract). Pilot (this lab,
zhangl64/pqc-verif-agent, Gate 2 approved 12-22): CBMC proofs of the HQC KEM layer (P1) and
memory safety (P2, P3) for HQC-1/3/5 at C level; hardware calls would sit exactly where the
pilot stubs functions (14 replaced by contracts).

## G. PQC accelerator targets (open RTL status)

HQC: unified RTL, TC 2025, https://doi.org/10.1109/tc.2025.3558044; LEAP, TVLSI 2023,
https://doi.org/10.1109/tvlsi.2023.3246923; LEAH, HOST 2026,
https://doi.org/10.1109/host68814.2026.11604895; Ibex tightly coupled, TCSII 2026,
https://doi.org/10.1109/tcsii.2026.3668482; PHOENIX, TCHES 2026,
https://doi.org/10.46586/tches.v2026.i3.1228-1255; HLS, https://doi.org/10.1007/978-3-031-29689-5_4.
Open RTL for these: UNCHECKED. ML-KEM/ML-DSA: ML-DSA-OSH, DATE 2026,
https://doi.org/10.23919/date69613.2026.11539720 (open source per title); Adams Bridge (open,
Caliptra), https://doi.org/10.1109/paine71115.2026.11820003; OTBN, TCHES 2026,
https://doi.org/10.46586/tches.v2026.i2.495-519; CFNTT (open, github.com/xiang-rc/cfntt_ref).

## H. Existing software seam for accelerators (checked 2026-12-22)

**mlkem-native native-backend API** - github.com/pq-code-package/mlkem-native, file
mlkem/src/native/api.h at commit 55fb700f5ad446dfe455cbc438b748540098b67e (opened). Backends
(e.g. `mlk_ntt_native`) plug in behind CBMC `__contract__`s. The NTT contract states only
aliasing, input bound |p|<q, output bound MLK_NTT_BOUND, and "unchanged on fallback"; it does
NOT state that the output equals the NTT of the input (functional correctness of native
assembly is done separately in HOL-Light). So an RTL accelerator could plug in here today,
and CBMC would give memory safety and bounds of the whole KEM, but not functional
correctness. A stronger shared contract (output = spec NTT) is the missing piece.

## I. Added after review r1 (2026-12-22)
- **pqverify** - github.com/turkananation/pqverify, HEAD d8403b5 (README read): Rust golden
  models + ACVP/KAT harness + C ABI for Verilator/cocotb co-simulation of PQC RTL. Testing,
  not proof.
- **ePrint 2026/1008** (https://eprint.iacr.org/2026/1008, abstract): unified Kyber/Dilithium
  FPGA with a probabilistic fault countermeasure; "provable" is not formal verification.
- **Adams Bridge paper** (https://doi.org/10.1109/paine71115.2026.11820003, abstract via ePrint
  2026/256): side-channel evaluated by TVLA; abstract does not mention formal verification
  (the repo report above does).

## J. Added after review r2 (2026-12-23)

**ILA predecessors (Subramanyan et al.)** - Template-based synthesis of ILAs for SoC
verification, FMCAD 2015, https://doi.org/10.1109/FMCAD.2015.7542266, and the parameterized
version, TCAD 2017, https://doi.org/10.1109/TCAD.2017.2764482 (both abstract; the ILA TODAES
paper, read, says this line covered an 8051 microcontroller with SHA (and AES) accelerators
and found 8 RTL bugs). The abstracts state the purpose directly: build a hardware abstraction,
verify the RTL against it, and use it to verify firmware that drives the accelerators. So the
idea "one abstraction shared by the firmware proof and the RTL check" is from 2015-2017, on
SoCs with symmetric crypto accelerators. What they do not do (from abstracts and the TODAES
summary): functional correctness of a public-key/PQC result against a standard, a C-level
KEM proof, or a single composed theorem. **DATE 2016**, https://doi.org/10.3850/9783981537079_0793
(abstract): information-flow (confidentiality/integrity) properties of firmware by symbolic
execution, with hardware modelled by the abstraction.

**Apple corecrypto** - Apple Security Research blog, 2026-05,
https://security.apple.com/blog/formal-verification-corecrypto/ (read via fetch summary):
ML-KEM and ML-DSA keygen/encaps/decaps/sign/verify verified at C (SAW vs a Cryptol model),
Cryptol to Isabelle against FIPS 203/204 (manual Isabelle spec), ARM64 assembly proved
equivalent to the C it replaces. Separately, the Public Key Accelerator (elliptic-curve
hardware) was verified in Isabelle; the blog does not say the PKA proofs are composed with
the software proofs, and the PKA is not PQC. Closest industrial work on both halves.

**FireBridge** - arXiv 2603.25969, https://doi.org/10.48550/arxiv.2603.25969 (read):
simulation-based hardware/firmware co-verification framework for systolic arrays and CGRAs;
not formal, no crypto.

**Rinne 2026** - Tampere thesis, FIPS 203 NTT on FPGA, https://trepo.tuni.fi/handle/10024/237342
(title/record only): screened as hardware implementation with simulation/test-vector
verification by title; not read; not formal per its record title. Kept as context.

**Erbsen PLDI 2024 correction**: per its abstract the server is specified down to machine code;
the Kami processor layer belongs to the 2021 paper.

## K. Added after review r3 (2026-12-23)

**Silver Oak** - Google Research, github.com/project-oak/silveroak, HEAD cccfdb4 (repo read;
workshop talk at PLARCH @ PLDI 2023 per the reviewer, no DOI). Coq: hardware written in Cava
(Coq EDSL, extracted to SystemVerilog) for OpenTitan peripherals (AES, HMAC/SHA-256), plus
Bedrock2 drivers compiled to RISC-V. `silveroak-opentitan/hmac/end2end/Sha256ToCava.v` states
`sha256_end2end_correct`: running the RISC-V driver binary on a machine whose device is the
Cava HMAC circuit yields the SHA-256 digest. In the same folder, the hardware-side invariant
and output-correctness lemmas end in `Admitted` (Bedrock2StateMachineToCavaHmac.v lines 54,
206, 213, 219; CavaHmacDevice.v line 56), and the AES driver proof admits its AES spec
instance (firmware/Aes/AesToRiscV.v line 135). So: the closest prior work to "one spec, two
proofs, composed" (symmetric crypto, unfinished in the public repo). Differences for us:
PQC public-key arithmetic against FIPS 203; existing human-written SystemVerilog (Adams
Bridge) instead of RTL generated from a Coq EDSL; an existing C library (mlkem-native, pilot
HQC) proved with automated tools (CBMC, SymbiYosys) instead of a Coq-native driver.

**Corrections from r3**
- Subramanyan FMCAD'15/TCAD'17: firmware verification is stated as enabled, not done; the
  firmware analysis is DATE'16. Bug counts differ by source (8 in the ILA TODAES summary for
  8051+SHA; 14 and 15 per the FMCAD/TCAD abstracts per the reviewer); both kept as reported.
- ILA TODAES AES case study models round-level encryption as an uninterpreted function: no
  functional AES correctness at that level (supports the functional-arithmetic gap).
- Apple corecrypto is a vendor blog (not peer reviewed); its stated caveats: the compiler is
  trusted, and some ML-DSA message sizes are covered only by testing.
- Rinne 2026: title contains "Verification"; full text not reachable (trepo.tuni.fi 403), so
  whether it is formal is unknown.
- Recent verified ML-KEM software to note (software only, abstract-level, per the reviewer):
  ePrint 2025/1607, https://eprint.iacr.org/2025/1607; ePrint 2026/1624,
  https://eprint.iacr.org/2026/1624. Not opened by me; context only.

## L. Public accelerator sources for the case studies (checked 2026-12-23)

| Design | Scheme / blocks | HDL | License | Pin | Notes |
|---|---|---|---|---|---|
| Adams Bridge (chipsalliance/adams-bridge) | ML-KEM + ML-DSA, NTT engine, controller | SystemVerilog | Apache-2.0 (LICENSE file) | main ef36ef9 | LUBIS block-level assertion suite in formal/ |
| pqc-hqc-hardware (caslab-code, Deshpande et al., SAC 2023, ePrint 2022/1183) | HQC-128/192/256 full KEM: poly_mult, RM and RS decoders (hqc_rmdecod_*, hqc_rsdecod_*), SHAKE256, fixed-weight sampler | Verilog (71 .v files) | GPL-3.0 | ef5d5d7 (2023-10-29) | Round-4-era HQC; arithmetic blocks match the pilot's contracted functions (vect_mul, reed_muller_decode, reed_solomon_decode); GPL means we fetch it by pinned commit, never vendor it |
| HSPA (github.com/nobsessive/HSPA, ACM TECS 2024) | HQC sparse polynomial multiplication | VHDL | MIT | e5cf451 | README contributors: P. He, Y. Tu, T. Bao, C. K. Koç, Jiafeng Xie (Villanova). Also on the Villanova SAC lab page (Prof. Jiafeng (Harvest) Xie) with older Binary Ring-LWE code zips. VHDL needs GHDL + the Yosys GHDL plugin |
| LEAH (ePrint 2026/763) and CEDAR (ePrint 2026/764), Tu, (Bao,) Xie | HQC full accelerator; RS-RM decoder | n/a | paper CC BY; no code link | - | No public source found |

ML-KEM alternatives found by web search are small personal repositories (single NTT butterflies, student coprocessors), not used. Adams Bridge stays the ML-KEM target.
Whether the Villanova Jiafeng Xie is the advisor's collaborator is not established by these sources; the advisor should confirm.

## M. Code repositories and issue trackers (checked 2026-12-23)
Method: GitHub public search (repositories, issues, pull requests) via `gh api search/*`, ~45
queries (logged in search-log.md round 6); GitLab project search API, 8 queries; READMEs read
from raw.githubusercontent.com; trees listed with blobless clones. No GitHub code search.
- pqc-assay (github.com/amarshat/pqc-assay @3cf62c2, MIT). SAW + Isabelle proofs of PQClean
  ML-DSA-44 reference C and HQC (multipliers incl. AVX2/FFT; v5.1.0 decoders, decrypt, PKE round
  trip, decaps). Level: source (C, LLVM). No hardware: grep for Verilog/RTL/accelerator found
  nothing. Relevance: HQC software side (functional vect_mul spec slot). Proofs not rerun.
- Nativity (github.com/hol-light-family/Nativity @0967b9e). HOL Light + s2n-bignum proofs that
  AArch64, x86-64 and RV32IM builds of mlkem-native and mldsa-native v2.1.0 implement FIPS 203/204
  (README). Level: machine code. No hardware accelerator. Relevance: ML-KEM software side.
- Adams Bridge (chipsalliance/adams-bridge @ef36ef9). formal/ has 20+ fv_* benches (NTT
  butterflies, ntt_ctrl CT/GS for ML-KEM and ML-DSA, ntt_top, sampler, decompress, SHA3, abr_ctrl,
  key vault). New since our r3 note: formal/fv_abr_ctrl/model/mlkem.h, a SystemC-style model of the
  controller's ML-KEM keygen/encaps/decaps sequence with FIPS 203 step comments, compiled into
  induction assertions (model/mlkem_abr_ctrl.sv). Values are abstract ports; no firmware.
  Issues/PRs with "formal": 1 issue (#247 coverage reports), PRs #279 and #319 (formal suite
  updates). None about firmware or driver proofs.
- Caliptra: caliptra-rtl has formal/ for ECC, SHA-256/512, HMAC, DRBG, DOE, none for ABR;
  caliptra-sw (Rust firmware, has ML-KEM/ML-DSA drivers) has no Kani/Verus/Prusti/CBMC files and
  no formal-verification issues or PRs. So the Adams Bridge driver is unproved.
- HSPA (nobsessive/HSPA): no formal files. kaushal022/NTT-Polynomial-Multiplier-Coprocessor
  (@0020c81): ML-KEM NTT coprocessor + PicoRV32 firmware; SymbiYosys proves only a BRAM
  no-collision property (k-induction), NuSMV an address generator; firmware not proved.
- Other hits, none composing SW and HW proofs: verity-signer (Lean-proved SPHINCS signer down to
  RISC-V machine code; the Baochip silicon is trusted, tested only); pqverify (Rust golden model +
  Verilator co-simulation, testing); QuantumSafe-V (simulation of caslab HQC SHAKE256 RTL);
  LENS (ReSP-Lab; RTL check of leakage contracts for processors, relevant to I3); QANARY artifacts
  (Lean proofs of masking composition for NTT pipelines, arXiv 2604.20793, relevant to I3);
  pqc-formal-circuits (Lean-proved small Boolean circuits for masked ML-KEM/HQC gadgets).
- mlkem-native issues/PRs on "accelerator": none about a hardware backend proof.
Verdict: no repository found composing a PQC software proof with an accelerator RTL proof, or
proving an accelerator with its driver. Labelled: searched public GitHub/GitLab metadata, not
private repos or full code text.
