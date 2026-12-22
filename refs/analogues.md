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
   (66/66 killed) transfers to measure whether interface proofs catch seam bugs.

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
