# Seed papers from the 2026-12-18 light scan

Written 2026-12-18 as abstract-only. Since 2026-12-22 the read status of each paper is kept in refs/notes.md (some of these were later read in full there).

## End-to-end / integration verification
- Erbsen et al. 2021, Integration verification across software and hardware for a simple embedded system, PLDI. https://doi.org/10.1145/3453483.3454065
- Erbsen et al. 2024, Foundational Integration Verification of a Cryptographic Server, PACMPL (PLDI). https://doi.org/10.1145/3656446
- Choi et al. 2017, Kami, PACMPL (ICFP). https://doi.org/10.1145/3110268
- Haselwarter et al. 2024, The Last Yard: foundational end-to-end verification of high-speed cryptography, CPP. https://doi.org/10.1145/3636501.3636961
- Zhou et al. 2023, Galápagos: verified low-level cryptography on heterogeneous hardware (incl. OTBN), CCS. https://doi.org/10.1145/3576915.3616603
- Choi, Kim, Kang 2025, Revamping Verilog Semantics for Foundational Verification, PACMPL. https://doi.org/10.1145/3763084

## Accelerator HW/SW interfaces and co-verification
- Huang et al. 2018, Instruction-Level Abstraction (ILA), TODAES. https://doi.org/10.1145/3282444
- Huang et al. 2024, 3LA: application-level validation of accelerator designs via a formal SW/HW interface, TODAES. https://doi.org/10.1145/3639051
- Mukherjee et al. 2017, Formal techniques for co-verification of HW/SW co-designs (HW-CBMC), DAC. https://doi.org/10.1145/3061639.3062253
- Leung, Bounov, Lerner 2015, C-to-Verilog translation validation, MEMOCODE. https://doi.org/10.1109/memcod.2015.7340466
- Herklotz et al. 2021, Formal verification of high-level synthesis (Vericert), PACMPL. https://doi.org/10.1145/3485494

## Leakage: HW/SW contracts, RTL constant time, masking
- Guarnieri et al. 2021, Hardware-Software Contracts for Secure Speculation, S&P. https://doi.org/10.1109/sp40001.2021.00036
- Lau, Erbsen, Chlipala 2026, Granite: modular verification of HW-SW leakage contracts, arXiv. https://doi.org/10.48550/arxiv.2607.27480
- Tan et al. 2025, Contract Shadow Logic, ASPLOS. https://doi.org/10.1145/3669940.3707243
- v. Gleissenthall et al. 2021, Xenon: solver-aided constant-time hardware verification, CCS. https://doi.org/10.1145/3460120.3484810
- Miao et al. 2023, Hardware Support for Constant-Time Programming, MICRO. https://doi.org/10.1145/3613424.3623796
- Amiot et al. 2026, aLEAKator, TCHES. https://doi.org/10.46586/tches.v2026.i2.132-166
- Iskander, Kirah 2026, Structural dependency analysis for masked NTT hardware (Adams Bridge), arXiv. https://doi.org/10.48550/arxiv.2604.15249
- Iskander, Kirah 2026, Fresh masking makes NTT pipelines composable (Lean 4), arXiv. https://doi.org/10.48550/arxiv.2604.20793

## PQC hardware and co-design (verification targets)
- Kamba 2026, FoldNTT (SMT/SymbiYosys-proved NTT core; reports CFNTT inverse-scaling bug), arXiv. https://doi.org/10.48550/arxiv.2609.06412
- Aguilar Melchor et al. 2023, Towards Automating Cryptographic Hardware Implementations: HQC (HLS). https://doi.org/10.1007/978-3-031-29689-5_4 (ePrint https://eprint.iacr.org/2022/1425)
- Schöffel, Feldmann, Wehn 2022, HW/SW co-design of HQC, WF-IoT. https://doi.org/10.1109/wf-iot54382.2022.10152031
- Ras et al. 2026, PHOENIX: shared ML-KEM/HQC coprocessor, TCHES. https://doi.org/10.46586/tches.v2026.i3.1228-1255
- Bisheh-Niasar et al. 2026, Adams Bridge accelerator (ML-KEM/ML-DSA), PAINE. https://doi.org/10.1109/paine71115.2026.11820003
- Niederhagen, Pham 2026, ML-KEM/ML-DSA on OpenTitan OTBN, TCHES. https://doi.org/10.46586/tches.v2026.i2.495-519
- Fritzmann, Sigl, Sepúlveda 2020, RISQ-V, TCHES. https://doi.org/10.46586/tches.v2020.i4.239-280
- Wang et al. 2024, HW-SW co-design for Kyber and Dilithium on RISC-V SoC FPGA, TCHES. https://doi.org/10.46586/tches.v2024.i3.99-135
- He, Bao, Xie, Amin 2023, compact RBLWE accelerators on FPGA, TRETS. https://doi.org/10.1145/3569457
- Pagliarini et al. 2024, REPQC: backdooring PQC accelerators, AsiaCCS. https://doi.org/10.1145/3634737.3657016

## Verified PQC software / surveys
- Almeida et al. 2023, Formally verifying Kyber Episode IV, TCHES. https://doi.org/10.46586/tches.v2023.i3.164-193
- Barbosa et al. 2021, SoK: Computer-Aided Cryptography, S&P. https://doi.org/10.1109/sp40001.2021.00008
