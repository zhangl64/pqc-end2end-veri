# Gap table (stage 1, 2026-12-22)

Columns: does the work prove (P) / test (T) / not cover (-) each layer for a PQC-relevant
design. "SW" = C/assembly crypto code; "IF" = HW/SW interface (commands, handshakes, memory
layout); "RTL" = accelerator RTL; "Comp" = SW and RTL proofs composed into one statement;
"Leak" = timing leakage across the boundary. Sources: refs/notes.md.

| Work | Crypto | Accelerator? | SW | IF | RTL | Comp | Leak | Scale note |
|---|---|---|---|---|---|---|---|---|
| Parfait (SOSP'24) | ECDSA, hash | no (CPU only) | P | P (CPU I/O) | P (SoC) | P | P (digital timing) | 100 core-h ECDSA |
| Knox (OSDI'22) | SHA, TOTP | SHA cores | P | P | P | P | P | no public-key (does not scale) |
| Erbsen PLDI'21/'24 | X25519 | no | P | P (MMIO) | P (Kami CPU) | P | - | Coq, manual |
| Granite (2026) | CT code | no | P | P (ISA contract) | P (CPU) | P | P | minimal core |
| Galapagos (CCS'23) | RSA, Falcon vrfy | OTBN (trusted ISA) | P (asm) | trusted | - | - | - | |
| 3LA / ILA (TODAES'18/'24) | none (ML) | yes | T | spec | P (RTL vs ILA) | T | - | |
| A-QED/G-QED (DAC'20/'23) | none | yes | - | - | P (bounded, consistency) | - | - | |
| HW-CBMC (DAC'17) | none | small | P (bounded) | P (bounded) | P (bounded) | bounded | - | small designs |
| Casas (DAC'23) | FHE NTT | yes | - | ISA spec | P | - | - | |
| FoldNTT (2026) | ML-KEM NTT | yes | - | - | P (arith), T (transform) | - | - | full transform beyond BMC |
| Masked NTT (Iskander'26), aLEAKator | ML-KEM/ML-DSA | yes | T (aLEAKator) | - | P/T (masking) | - | P (probing) | |
| Marian FV (DAC'26) | AES/SHA vector | Zvk unit | - | ? | P (unbounded) | - | - | scope vs handshakes UNCHECKED |
| Leakage contracts (LeaVe etc.) | n/a | no (CPUs) | - | contract | P | partial | P | CPUs only |
| Park'26a/b, Giannini'26 | ML-KEM/ML-DSA | yes | T | T (bugs found) | T (+1 bounded check) | T | - | testing; seam bugs |
| Pilot (this lab) | HQC | no | P (CBMC, C) | stubs | - | - | P5 binary CT (tested sweep) | 14 contracts |

## Gaps (each with the evidence that it is open)

G1. **No proof composes PQC software with a PQC accelerator's RTL.** End-to-end works
(Parfait, Knox, Erbsen, Granite) have no public-key accelerator and no PQC; PQC hardware work
(FoldNTT, masked NTT, Marian FV) proves blocks without software; PQC integration work (Park,
Giannini) only tests. Searched: refs/search-log.md (T1, T2, D2c and walks of erbsen21, ila18,
galapagos23, 3la24). Caveat: Google Scholar and DBLP not searched (blocked).

G2. **No formal HW/SW interface spec for a crypto accelerator that both sides are proved
against.** ILA/3LA defines such specs for ML accelerators and validates the software side by
simulation; Galapagos trusts the OTBN ISA. Nobody uses the same contract as (a) the software
proof's stub and (b) the RTL's refinement target.

G3. **Seam bugs are found only by testing.** Park'26a/b, Giannini'26 and our Marian bugs are
handshake, reset, encoding and ordering bugs at the boundary, which pass KATs. A-QED-style
consistency checks and HW-CBMC never targeted them in crypto accelerators.

G4. **No leakage contract for command-driven accelerators.** HW/SW leakage contracts exist
for CPUs (Guarnieri, LeaVe, Granite); RTL constant-time tools (Xenon) work on hardware alone;
the pilot's binary CT check (P5) treats accelerator calls as opaque.

G5. **Full NTT/transform correctness at RTL is out of reach of BMC** (FoldNTT). An unbounded
proof (k-induction or a structured refinement to the spec) would be needed for G1 anyway.
