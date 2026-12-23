# Search log

## 2026-12-18 light scan (paused project; abstracts only)
Source: OpenAlex works search (api.openalex.org, via the sci-core-lit-review helper
`search_openalex`, filter from_publication_date 2015-01-01 or 2017-01-01, top 6-8 hits each).
Queries:
1. formal verification post-quantum cryptography hardware accelerator
2. formal verification NTT hardware Kyber Dilithium RTL
3. hardware software co-verification cryptographic accelerator end-to-end
4. integration verification across software and hardware embedded system
5. hardware-software contracts constant-time side channel
6. verification high-level synthesis cryptography equivalence C RTL
7. OpenTitan OTBN formal verification cryptography
8. post-quantum cryptography hardware software co-design accelerator RISC-V
9. masked hardware verification netlist CPU side channel formal
10. Cryptol SAW hardware verification
11. verified compiler hardware description cryptography Fiat
12. Kyber hardware accelerator Xie
13. integration verification across software and hardware for a simple embedded system
14. instruction-level abstraction accelerator verification
15. 3LA application-level validation of accelerator designs
16. hardware-software contracts for secure speculation
17. Iodine verifying constant-time execution of hardware
18. Coco co-design co-verification masked software implementations CPU
19. Kami platform hardware components Coq
20. verified accelerator cryptography Coq Bluespec
21. formally verified post-quantum hardware Kyber
22. OTBN big number accelerator verified
23. constant-time hardware verification information flow Verilog
24. verifying hardware accelerator driver interface software
25. end-to-end verification cryptographic hardware software stack
26. translation validation high-level synthesis
27. HQC hardware implementation high-level synthesis
28. towards automating cryptographic hardware implementations HQC
29. Adams Bridge ML-DSA accelerator Caliptra
30. HW-CBMC EBMC Verilog C co-verification (1 hit only)
31. Kyber hardware software interface verification accelerator driver
32. Jiafeng Xie post-quantum hardware
Web search: "Towards Automating Cryptographic Hardware Implementations" HQC HLS eprint ->
https://eprint.iacr.org/2022/1425 (abstract page opened).
DOIs of all cited works resolved with verify_dois (Crossref/doi.org): 33 checked, 0 not
found, 0 retracted (retraction not checked for the arXiv DOIs).
Not done: Google Scholar, DBLP, backward/forward citation walks, full texts.

## 2026-12-22 stage 1 full review (resumed by advisor)

Tools: OpenAlex works search via the sci-core-lit-review helper `search_openalex` (top 8-10 hits,
mostly from 2015), `expand_citations` for walks, arXiv via `arxiv_pdf` + pypdfium2, WebSearch/WebFetch
for ePrint and venue pages. Raw hit lists kept in the session work folder (sweep1.json, sweep2.json,
walks.json); the hit counts below are from those files.

### Sweep 1: direct (D*) and analogous (A*) queries

- D2a: "formal verification number theoretic transform hardware" (10 hits)
- D2b: "formally verified Keccak SHA-3 hardware" (10 hits)
- D2c: "post-quantum cryptography RTL formal verification model checking" (10 hits)
- D2d: "verification of lattice cryptography hardware accelerator correctness" (10 hits)
- D2e: "masking verification post-quantum hardware ML-KEM" (10 hits)
- D2f: "Kyber hardware bug fault formal" (10 hits)
- D3a: "hardware software co-verification accelerator formal" (10 hits)
- D3b: "verified device driver hardware model" (10 hits)
- D3c: "end-to-end verification system on chip software hardware" (10 hits)
- D3d: "refinement proof hardware accelerator software interface" (10 hits)
- D3e: "co-verification C Verilog bounded model checking" (10 hits)
- D3f: "verification cryptographic coprocessor firmware" (10 hits)
- D3g: "verified compilation to accelerator instruction set" (10 hits)
- D4a: "leakage contract hardware accelerator" (10 hits)
- D4b: "constant-time verification hardware software co-design" (10 hits)
- D4c: "timing side channel cryptographic accelerator verification" (10 hits)
- D4d: "information flow verification hardware crypto core" (10 hits)
- D5a: "equivalence checking C RTL cryptographic hardware" (10 hits)
- D5b: "high-level synthesis post-quantum cryptography verification" (10 hits)
- D5c: "high-level synthesis security side channel constant time" (10 hits)
- D6a: "RISC-V cryptography extension formal verification" (10 hits)
- D6b: "vector cryptography extension verification RTL" (10 hits)
- D6c: "verified cryptographic assembly instruction set extension" (10 hits)
- D6d: "OpenTitan formally verified cryptographic code OTBN" (10 hits)
- D7a: "post-quantum instruction set extension RISC-V lattice" (10 hits)
- D7b: "hardware software codesign ML-DSA accelerator" (10 hits)
- D7c: "HQC hardware accelerator" (10 hits)
- D7d: "post-quantum cryptography hardware survey FPGA ASIC" (10 hits)
- A1a: "verification machine learning accelerator software stack" (10 hits)
- A1b: "formal software hardware interface accelerator compiler" (10 hits)
- A2a: "zero-knowledge proof hardware accelerator verification" (10 hits)
- A2b: "fully homomorphic encryption accelerator correctness verification" (10 hits)
- A3a: "verified FFT hardware theorem proving" (10 hits)
- A3b: "formal verification DSP hardware fixed point" (10 hits)
- A4a: "assume guarantee contracts component based design cyber-physical" (10 hits)
- A4b: "interface automata contract refinement hardware software" (10 hits)
- A5a: "ISA specification conformance processor verification Sail" (10 hits)
- A5b: "instruction set architecture formal specification RTL verification" (10 hits)
- A6a: "translation validation compiler optimization verification" (10 hits)
- A7a: "SmartNIC offload verification" (10 hits)
- A7b: "eBPF offload hardware verification" (10 hits)
- A8a: "transaction level model RTL equivalence SystemC verification" (10 hits)
- A8b: "virtual prototype hardware software co-verification" (10 hits)
- A9a: "proof-carrying hardware FPGA" (10 hits)
- A10a: "verified storage controller firmware hardware" (10 hits)
- A11a: "GPU kernel verification data race functional" (10 hits)
- A12a: "differential testing hardware software co-simulation fuzzing accelerator" (10 hits)
- A13a: "hardware fuzzing cryptographic accelerator bugs" (10 hits)

### Sweep 2: targeted follow-ups (T*)

- T1: "end-to-end verification post-quantum key encapsulation hardware accelerator software" (10 hits)
- T2: "verified post-quantum cryptography accelerator driver" (10 hits)
- T3: "A-QED accelerator quick error detection formal" (10 hits)
- T4: "hardware firmware co-verification accelerator cycle-accurate" (10 hits)
- T5: "verified hybrid hardware software driver" (10 hits)
- T6: "compositional verification hardware software interface specification model checking" (10 hits)
- T7: "ML-KEM hardware verification functional correctness RTL" (10 hits)
- T8: "NTT accelerator bug inverse scaling hardware verification" (10 hits)
- T9: "Keccak accelerator formal verification RTL SHA-3 core proof" (10 hits)
- T10: "post-quantum accelerator constant-time hardware verification timing" (10 hits)
- T11: "verified hardware software co-design security formal" (10 hits)
- T12: "interface specification accelerator instruction level abstraction security" (10 hits)
- T13: "OpenTitan big number accelerator verification proof correctness" (10 hits)
- T14: "RISC-V vector cryptography Zvk verification" (8 hits)
- T15: "Jasmin verified compiler RISC-V cryptography" (10 hits)
- T16: "mlkem-native formal verification CBMC HOL Light" (2 hits)
- T17: "translation validation hardware synthesis cryptographic" (10 hits)
- T18: "Verilog C equivalence checking SMT hardware model software model" (10 hits)
- T19: "specification mismatch hardware software integration bugs embedded security" (10 hits)
- T20: "cross-layer verification cryptographic system hardware" (10 hits)

### Citation walks (OpenAlex references = backward, cited-by = forward)

- erbsen21: 32 backward, 25 forward
- ila18: 40 backward, 25 forward
- galapagos23: 40 backward, 6 forward
- hwcbmc17: 17 backward, 25 forward
- guarnieri21: 40 backward, 25 forward
- xenon21: 40 backward, 25 forward
- 3la24: 40 backward, 16 forward
- aqed20: 23 backward, 19 forward
- leave23: 40 backward, 25 forward
- marianfv26: 28 backward, 0 forward
- episode4: 40 backward, 25 forward

### Other sources and access results (2026-12-22)
- Google Scholar: curl from the container returns 403 (bot wall); the advisor's desktop
  built-in browser got HTTP 429 "unusual traffic" at 23:47 UTC for the query
  `"end-to-end" verification "post-quantum" "hardware" "software" accelerator formal`
  (since 2020). Scholar was therefore NOT searched; the gap claim is checked against
  OpenAlex + arXiv + ePrint only. Logged as a limitation.
- DBLP (dblp.org) and IACR ePrint (eprint.iacr.org): proxy 403 from shell and kernel.
  ePrint reached through WebSearch/WebFetch (abstract pages); DBLP not searched (venue
  coverage overlaps OpenAlex).
- arXiv full texts read (arxiv_pdf): FoldNTT 2609.06412, FireBridge 2603.25969,
  Granite 2607.27480, Park et al. 2609.04058 and 2611.25339.
- Read via author pages: Parfait (SOSP 2024, people.csail.mit.edu), Knox (OSDI 2022),
  Galapagos (CCS 2023).
- Failed full-text fetches: dl.acm.org PDFs (client error) - Marian FV (DAC 2026,
  10.1145/3770743.3804151) unread; cic.iacr.org robots-disallowed - Trieu NTT unread.
- WebSearch/WebFetch were used to reach ePrint abstracts, the CFNTT GitHub issues
  (github.com/xiang-rc/cfntt_ref issues #4 and #7) and author PDFs; the exact WebSearch
  strings were not recorded in this session (a logging gap, noted for the reviewer).

### Round 2 after review r1 (2026-12-22, ~00:00 UTC on 12-23)
- Raw OpenAlex hit lists now committed: refs/raw/sweep1.json, sweep2.json, walks.json.
- Screening of walks: titles of all backward/forward hits were screened against the stage
  question; kept items are those cited in refs/notes.md; the rest were rejected as off-topic
  (generic OS/compiler verification, ML accelerator performance, CPU microarchitecture). This
  screening was done by title in-session and not recorded per item (logging gap).
- Semantic Scholar API (api.semanticscholar.org) and dblp.org: proxy 403 (tried as Scholar
  substitutes). Not searched.
- Repository check of candidate RTL: chipsalliance/adams-bridge formal/ directory (LUBIS
  report) read; xiang-rc/cfntt_ref README read by the reviewer.
- WebSearch strings (recorded):
  1. "formal verification post-quantum accelerator firmware driver composed proof ML-KEM RTL
     software end-to-end" (extended) -> pqverify (testing), Park'26a, formosa-mlkem (software).
  2. "eprint.iacr.org verified hardware software co-design Kyber Dilithium accelerator formal
     proof interface" -> ePrint 2026/312 (RISQrypt), 2024/1192, 2026/1008 (not formal).
  3. "Caliptra Adams Bridge firmware formal verification ML-DSA ML-KEM driver" -> Adams
     Bridge spec pages, ePrint 2026/256 (Adams Bridge paper; TVLA, no formal claim).
- ILA TODAES full text read via arXiv 1801.01114 (arXiv PDF); the DAC 2018 PDF host
  (cs.princeton.edu) is blocked.

### Round 3 after review r2 (2026-12-23 UTC)
- Disclosure: the first-round walks (refs/raw/walks.json) were capped at 40 backward and 25
  forward hits per paper, sorted by citation count. This cap was not logged before and is how
  the ILA predecessors were missed.
- Uncapped walks (OpenAlex referenced_works + filter cites:, all pages) for 13 papers: Parfait,
  FoldNTT, Casas, ILA-firmware DAC'18, ILA TCAD'17, ILA FMCAD'15, ILA TODAES'18, 3LA, Erbsen
  21/24, Galapagos, HW-CBMC, A-QED. Raw: refs/raw/walks2_uncapped.json. Knox has no DOI in
  OpenAlex and was not walked.
- Screening: forward hits filtered by title keywords (quantum, kyber, ML-KEM/DSA, lattice,
  NTT, HQC, Falcon, crypt, accelerat, firmware, co-verif, HW/SW, end-to-end, leakage); 60
  matches read by title, abstracts opened where unclear. No composed software+RTL proof for
  a PQC scheme found. New items noted: Subramanyan FMCAD'15/TCAD'17, DATE'16, Apple corecrypto
  (via the reviewer), High-Assurance PQ Key Exchange thesis (Quaresma 2026, Jasmin software
  only, https://hdl.handle.net/2066/335833), HW/SW co-verification of Rust designs (ISVLSI'25,
  no crypto by title), Formal firmware verification of a VM-level TEE (HOST'26, no PQC by title).

### Round 4 after review r3 (2026-12-23 UTC)
- Silver Oak found by the reviewer (workshop talk + repo, no DOI; absent from every OpenAlex
  hit list): evidence that OpenAlex-only coverage misses non-DOI work; strengthens the
  Scholar/DBLP request in DIGEST.md. Repo cloned (cccfdb4) and the end-to-end folder read.
- Round-3 screening scope: forward lists screened by keyword (above); backward lists of the
  13 seeds screened by title only for pre-2020 PQC/accelerator verification; near-misses
  kept: HW/SW Formal Co-Verification of Rust-based Designs (ISVLSI 2025,
  https://doi.org/10.1109/isvlsi65124.2025.11130337), Formal Firmware Verification of an
  At-Scale VM-level TEE (HOST 2026, https://doi.org/10.1109/host68814.2026.11604884); both
  without crypto accelerators by title.

### Round 5: advisor-requested novelty searches (2026-12-23 UTC)
- OpenAlex (top 25 each, raw in refs/raw/novelty_round5.json): "end-to-end verification
  post-quantum accelerator"; "formally verified Kyber hardware software"; "instruction-level
  abstraction cryptographic accelerator firmware"; "hardware software co-verification
  post-quantum cryptography"; "formal verification HQC hardware accelerator"; "verified driver
  cryptographic accelerator RTL proof composition". Screened by title: no composed SW+RTL
  proof for a PQC scheme; only already-known items (ILA line, Galapagos, masked-NTT, FoldNTT,
  aLEAKator, HIVE).
- WebSearch (extended): '"end-to-end" formal proof post-quantum "hardware accelerator"
  software composition Coq OR Lean OR Isabelle ML-KEM OR HQC 2026' -> no composed proof;
  'open source HQC hardware implementation Verilog GitHub RTL accelerator HQC-128' and
  'open source ML-KEM Kyber hardware accelerator Verilog GitHub license FPGA RTL' -> design
  list in notes L; 'Jiafeng Xie HQC LEAP LEAH accelerator source code GitHub' -> Villanova
  lab page, HSPA, ePrint 2026/763 and 2026/764.
- DBLP API (dblp.org) and Semantic Scholar API (api.semanticscholar.org): proxy answer
  "no rule or network setting allows this host". Not searched; hosts to allow: dblp.org,
  api.semanticscholar.org.
- Google Scholar: not attempted again (bot check; no workaround by policy). Still unchecked.

## Round 6, 2026-12-23 (DBLP, Semantic Scholar, code repositories)
- DBLP (dblp.org/search/publ/api, host allowed by advisor): every request answers HTTP 202 with
  an anti-bot page ("Making sure you're not a bot"). Not bypassed. 0 queries run.
- Semantic Scholar graph API: 7 queries, retried with 8-32 s backoff; 5 got HTTP 429 every time.
  Ran: "hardware software co-verification post-quantum" (30 hits, no composed PQC SW+HW proof),
  "Silver Oak Cava Bedrock2" (0 hits). Raw: refs/raw/novelty_round6_dblp_s2.json.
- GitHub repository search (`gh api search/repositories`), queries: post-quantum formal
  verification hardware accelerator; kyber rtl formal verification; ml-kem verilog formal;
  adams-bridge formal; pqc accelerator driver verification; dilithium rtl formal verification;
  hqc hardware formal; kyber sva assertions; mlkem symbiyosys; ntt rtl formal proof; kyber formal
  verification; dilithium formal verification; ml-kem formal verification; post-quantum hardware
  verification; pqc hardware software co-verification; caliptra formal; adams bridge; kyber
  accelerator; hqc accelerator; silver oak cava; instruction level abstraction accelerator;
  hardware software contract verification; ntt hardware verification; ml-dsa hardware formal;
  cryptographic accelerator driver verified; hardware software co-verification; firmware rtl
  co-verification; end-to-end verification accelerator; verified driver accelerator; OpenNTT;
  rtl formal ml-kem; hqc rtl; ntt sva formal; kyber rtl verification; ml-kem rtl.
- GitHub issue + PR search (is:issue / is:pull-request): repo:chipsalliance/adams-bridge formal;
  repo:chipsalliance/caliptra-sw formal; repo:pq-code-package/mlkem-native accelerator;
  post-quantum accelerator formal verification; kyber hardware formal verification; hqc hardware
  formal.
- GitLab project search (api/v4/projects?search=): post-quantum verification; kyber verilog; hqc
  hardware; pqc formal; kyber formal; ml-kem hardware; dilithium hardware; pqc accelerator.
- Repos opened (README and/or tree): pqc-assay, Nativity, adams-bridge, caliptra-sw, caliptra-rtl,
  caliptra-mcu-sw, HSPA, kaushal022 NTT coprocessor, verity-signer, pqverify, QuantumSafe-V,
  LENS, QANARY, pqc-formal-circuits, acctendangc NTT accelerator, vyges-ip/adams-bridge, PKA_PQC_IP.
- Result: no composed SW+HW PQC proof and no accelerator+driver proof found (refs/notes.md M).
