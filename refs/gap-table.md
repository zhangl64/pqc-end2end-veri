# Gap table (stage 1, 2026-12-22)

Columns: does the work prove (P) / test (T) / not cover (-) each layer for a PQC-relevant
design. "SW" = C/assembly crypto code; "IF" = HW/SW interface (commands, handshakes, memory
layout); "RTL" = accelerator RTL; "Comp" = SW and RTL proofs composed into one statement;
"Leak" = timing leakage across the boundary. Sources: refs/notes.md. A `*` marks an entry
that rests on the abstract only (paper not read in full).

| Work | Crypto | Accelerator? | SW | IF | RTL | Comp | Leak | Scale note |
|---|---|---|---|---|---|---|---|---|
| Parfait (SOSP'24) | ECDSA, hash | no (CPU only) | P | P (CPU I/O) | P (SoC) | P | P (digital timing) | 100 core-h ECDSA |
| Knox (OSDI'22) | SHA, TOTP | SHA cores | P | P | P | P | P | no public-key (does not scale) |
| Erbsen PLDI'21 | simple embedded app | no | P* | P* (MMIO) | P* (Kami CPU) | P* | - | Coq, manual |
| Erbsen PLDI'24 (crypto server) | X25519 | no | P* | P* (MMIO) | - (machine code) | P* | - | |
| Silver Oak (Google, repo cccfdb4) | SHA-256/HMAC, AES (OpenTitan) | yes | P (Bedrock2 driver) | P | P (Cava-generated RTL) | P, with Admitted HW lemmas | - | Coq; RTL generated, not existing |
| Subramanyan FMCAD'15/TCAD'17 (ILA synthesis) | AES, SHA accelerators | yes | enabled* (done in DATE'16) | ILA | P* (RTL vs ILA, bugs found) | partial* | - | 8051 SoC |
| Apple corecrypto (2026 blog) | ML-KEM, ML-DSA; PKA = ECC | PKA (ECC) | P (C, asm vs FIPS) | - | P (PKA, Isabelle) | not stated | - | separate proofs |
| Granite (2026) | CT code | no | P | P (ISA contract) | P (pipelined CPU) | P | P | |
| Galapagos (CCS'23) | RSA, Falcon vrfy | OTBN (trusted ISA) | P (asm) | trusted | - | - | - | |
| ILA (TODAES'18) | AES (case study) | yes | - | spec | P (RTL vs ILA) | - | - | HW side only, per paper |
| ILA firmware (DAC'18) | secure boot | yes | P* (security props) | ILA models | - | P* | - | |
| 3LA (TODAES'24) | none (ML) | yes | T* | spec | P* | T* | - | |
| A-QED/G-QED (DAC'20/'23) | none* | yes | - | - | P* (bounded, consistency) | - | - | |
| HW-CBMC (DAC'17) | none* | small | P* (bounded) | P* (bounded) | P* (bounded) | bounded* | - | small designs |
| Casas (DAC'23) | FHE NTT | yes | - | ISA spec* | P* | - | - | |
| FoldNTT (2026) | Falcon/FN-DSA NTT (q=12289) | yes | - | - | P (arith), T (transform) | - | - | full transform beyond BMC |
| Adams Bridge LUBIS report (repo, v3.0) | ML-KEM, ML-DSA | yes (Caliptra) | - | P (ABR_CTRL/KeyVault FSM, block level) | P (19 blocks, SVA; some bounded or simulation-closed) | - | - | no whole-NTT equality, no firmware/C link |
| Masked NTT (Iskander'26), aLEAKator | ML-KEM/ML-DSA | yes | T (aLEAKator) | - | P/T (masking) | - | P (probing) | |
| Marian FV (DAC'26) | AES/SHA vector | Zvk unit | - | P* (handshake invariants, per abstract) | P* (unbounded) | - | - | exact scope unchecked |
| Leakage contracts (LeaVe etc.) | n/a | no (CPUs) | - | contract | P | partial | P | CPUs only |
| Park'26a/b, Giannini'26 | ML-KEM/ML-DSA | yes | T | T (bugs found) | T (+1 bounded check) | T | - | testing; seam bugs |
| Pilot (this lab, pqc-verif-agent agent d512e2c) | HQC | no | P (CBMC, C) | stubs | - | - | P5 binary CT [bounded, per binary]; expected pre-fix leak not seen | 14 functions replaced by memory-safety contracts (not functional) |
| pqc-assay* (repo @3cf62c2, read, not rerun) | HQC, ML-DSA | no | P (SAW+Isabelle, C; HQC PKE functional given vect_mul spec) | - | - | - | - | code repo, no paper; CPU only |
| Nativity* (repo @0967b9e, README read) | ML-KEM, ML-DSA | no | P (HOL Light, machine code) | - | - | - | - | CPU only |

## Gaps (each with the evidence that it is open; revised after review r1)

G1. **No proof composes PQC software with a PQC accelerator's RTL into one statement.**
End-to-end works (Parfait, Knox, Erbsen, Granite) have no public-key accelerator and no PQC.
PQC hardware proofs stop at the block boundary: the Adams Bridge report proves 19 blocks and
the controller FSM but states no link to firmware or C; FoldNTT proves arithmetic only;
masking work checks probing security. PQC integration work (Park, Giannini, pqverify) tests.
Code repositories (GitHub, GitLab, issues and PRs; notes M, 2026-12-23) show the same: C and
machine-code proofs (pqc-assay, Nativity), RTL block proofs (Adams Bridge formal/, now with a
command-sequence model for ML-KEM), and an unproved driver (caliptra-sw), never joined.
Caveat: Google Scholar and DBLP were not reachable, and Semantic Scholar answered 1 of 7
queries (see search-log round 6).

G2. **No interface spec for a PQC accelerator that a software proof and an RTL proof both
use.** Narrowed after reviews r1-r3. The shared-abstraction idea itself is old:
Subramanyan et al. (FMCAD'15, TCAD'17) build ILAs for SoCs with AES/SHA accelerators so both
firmware and RTL can be verified, and Silver Oak composes a Coq driver proof with a Coq-
generated SHA-256 circuit (some hardware lemmas still admitted). ILA already gives interface specs for accelerators and proves
RTL against them, including an AES accelerator, and DAC'18 co-verifies firmware security
properties against ILA models. Open: (a) PQC/public-key arithmetic commands (NTT, point-wise
mult, sampling) with functional specs, (b) the same contract consumed by a C-level functional-correctness proof of the
KEM against FIPS 203 (earlier ILA work proves firmware safety/security properties, not
crypto results) (the pilot's CBMC style, or mlkem-native's backend contracts, which today state bounds
only), (c) composition into KEM-level correctness.

G3. **Seam bugs in PQC accelerators are mostly found by testing.** Narrowed: Adams Bridge has
formal block-level checks of its controller/KeyVault interface, and Marian FV reportedly has
handshake invariants. Open: the HW/SW seam itself (driver sequence, encodings, reset state,
operand order, as in Park'26a/b and Giannini'26) is not checked against a contract on both
sides. Whether A-QED or HW-CBMC were ever applied to crypto accelerators is judged from
abstracts only.

G4. **No leakage contract for command-driven accelerators.** HW/SW leakage contracts exist
for CPUs (Guarnieri, LeaVe, Granite); RTL constant-time tools (Xenon) work on hardware alone;
the pilot's binary CT check (P5) treats accelerator calls as opaque.

G5. **Whole-transform NTT correctness at RTL is not proved unboundedly**: FoldNTT says it is
beyond BMC; the Adams Bridge report closes some NTT proofs by bound review or simulation and
states no whole-NTT equality. An unbounded per-command refinement proof is needed for G1.
