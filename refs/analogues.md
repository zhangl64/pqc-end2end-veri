# Analogous techniques from other fields (stage 1, 2026-12-22)

Problem abstractions, then techniques that solve them elsewhere. Sources in refs/notes.md.

**P-a: "two independently verified components must agree on one interface"**
1. *ILA / 3LA (ML accelerators).* Accelerator commands as instructions with state-update
   semantics. Transfers: a PQC accelerator is command-driven (load poly, NTT, mult, read
   back). Must change: crypto needs exact modular/GF(2) arithmetic specs and secret-
   independence, not just functional tensor ops; and the software side must be proved, not
   co-simulated. Applied to PQC: not found.
2. *Assume-guarantee contracts (CPS, Benveniste et al. 2018, https://doi.org/10.1561/9781680834031).*
   Contract refinement with compositional proof. Transfers directly as the composition rule
   (SW assumes the contract, RTL guarantees it). Must change: discrete cycle-level timing,
   bit-precise data. Applied to PQC: not found.
3. *Efeu (I2C drivers, EuroSys 2025).* Verified hybrid HW/SW split chosen per layer. Transfers:
   choose which KEM sub-functions go to RTL with one spec. Must change: crypto arithmetic is
   far larger than protocol FSMs.

**P-b: "the full datapath is too deep for bounded model checking"**
4. *Casas et al. (FHE engine, DAC 2023)* and *A-QED functional decomposition (FMCAD 2021)*:
   verify per-instruction against ISA, then reason about sequences above the RTL. Transfers to
   NTT/HQC multiplier cores (G5). Applied to PQC: FoldNTT proves arithmetic only.
5. *Bind the gap (PLDI 2022, https://doi.org/10.1145/3519939.3523439)*: matching software FFT
   code to FFT accelerators by behavioural equivalence. Transfers: matching PQClean poly code
   to an accelerator command. Must change: equivalence must be proved, not tested.

**P-c: "bugs live in handshakes, not datapaths"**
6. *A-QED self-consistency* and *HIVE scenario decomposition (TCAD 2024)*: spec-free bug
   hunting for accelerators and firmware. Transfers: catch ackfix/doneid-style bugs before a
   full spec exists. Applied to PQC accelerators: not found.
7. *Mutation adequacy (Park'26b used netlist mutants)*: our pilot's mutation discipline
   (70/70 mutants behave as expected, pilot RESULTS.md at d512e2c) transfers to measure whether interface proofs catch seam bugs.

**P-d: "leakage must be specified at the boundary between two layers"**
8. *HW/SW leakage contracts for CPUs (Guarnieri 2021; LeaVe 2023; Granite 2026)*. Transfers:
   define a per-command leakage contract for an accelerator (e.g. "latency depends only on
   command and public length"). Must change: accelerators have DMA/handshake observations,
   not pipeline/speculation ones. Applied to accelerators: not found.
9. *Information-preserving refinement (Knox/Parfait)*: single statement covering function +
   timing leakage. Transfers in principle; must change: scale (100 core-h for ECDSA) - use the
   accelerator contract to cut the circuit into pieces.

**P-e: "translation from high-level description to RTL is untrusted"**
10. *HLS translation validation / Vericert (https://doi.org/10.1145/3485494)*: relevant if the
    target RTL comes from HLS (HQC HLS, ePrint 2022/1425). Lower priority: verified HLS is an
    active area of its own.

**Added after review r1**
11. *Cryptol + SAW (Galois; Browning and Hurd, https://www.gilith.com/papers/sharcs2012.pdf).*
    One executable spec checked against both software (LLVM/JVM) and hardware (via
    equivalence checking). Why it transfers: the closest existing "one spec, both sides"
    tooling. What must change: SAW checks each side against the spec separately; it does not
    model the driver/handshake seam or compose the two into a KEM-level statement. Applied to
    PQC: yes, software side (Apple corecrypto ML-KEM/ML-DSA, see notes J); no hardware composition.
12. *veri-titan (https://github.com/secure-foundations/veri-titan).* Dafny/Vale proofs of
    OTBN assembly (RSA, Falcon); the OTBN ISA is trusted. Transfers as the software-on-
    accelerator half; must change: prove the RTL against the same ISA model. Applied to PQC:
    yes (Falcon verify), software side only.

Screening outcome for the analogous queries (A* in search-log): hits outside these 12 entries
were read as titles/abstracts and rejected as off-topic (CPS contracts beyond Benveniste,
general SoC co-simulation, FHE offload systems without verification).

**Field completion for entries 3-10 (review r1, issue 11)**
- 3 Efeu: applied to PQC? not found.
- 4 Casas / A-QED decomposition: must change - lattice NTT and GF(2) HQC arithmetic need
  per-command functional specs, and A-QED consistency is not functional correctness.
- 5 Bind the gap: applied to PQC? not found.
- 6 A-QED / HIVE: must change - consistency checks need a functional contract added to cover
  wrong-but-consistent results (e.g. the CFNTT 2^10 scaling bug is self-consistent).
- 7 Mutation adequacy: must change - mutants at the seam (handshake, encoding, reset), not
  only in datapaths; applied to PQC? Park'26b used netlist mutants (testing).
- 9 IPR (Knox/Parfait): applied to PQC? not found.
- 10 Verified HLS: applied to PQC? not found (HQC HLS work is not verified).
- ZK/FHE accelerator queries (A2a/A2b), GPU kernels (A11a), storage firmware (A10a): screened
  by title/abstract; only Casas (FHE) kept; the rest are performance papers without
  verification.
