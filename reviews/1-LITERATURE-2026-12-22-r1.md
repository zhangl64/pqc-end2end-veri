# Review: 1-LITERATURE, round 1

- Stage: 1-LITERATURE
- Repo / branch / commit reviewed: pqc-end2end-veri, `agent`, 0b3c16a
- Date: 2026-12-22
- Reviewer: independent reviewer subagent (fresh context)
- Files reviewed: refs/search-log.md, refs/notes.md, refs/gap-table.md, refs/analogues.md,
  refs/ideas.md, refs/seed-papers.md, lab-notebook/2026-12-22-01.md, STATE.md, TOPIC.md,
  CLAUDE.md, DIGEST.md, FEEDBACK.md; commons RULES.md (read via `gh api`).

## Verdict: REVISE

The review is well organised and honest about what was read in full and what was not. Every
citation I checked exists. But: (a) one gap-table row is factually wrong, and the error carries
into the lead idea's target; (b) an existing industrial formal-verification effort on one of the
two named candidate RTL targets is missing; (c) the G2 novelty claim is stated more strongly than
the cited evidence allows, given the ILA firmware/hardware co-verification line, which was read
only as abstracts; (d) Google Scholar, DBLP and the logged ePrint searches are missing or cannot
be reproduced. None of these blocks the stage, but each must be fixed or explicitly escalated
before the slides go to the advisor.

## What I checked (so the developer can reproduce)

- All 68 unique DOIs in refs/*.md were resolved: 52 via api.crossref.org, 4 more after a 429
  retry, A-QED² (FMCAD 2021, TU Wien DOI) via api.openalex.org, and the 10 arXiv DOIs via
  export.arxiv.org (titles and first authors match the notes). doi.org and api.datacite.org
  were blocked by the proxy. No missing or misattributed DOI found.
- Read the abstracts of FoldNTT 2609.06412, Park 2609.04058, Park 2611.25339, Granite 2607.27480,
  Marian FV (10.1145/3770743.3804151), Casas DAC'23, Trieu CiC'26, A-QED², ILA arXiv 1801.01114,
  ILA-firmware DAC'18, ILA SoC-protocol TODAES'23, ILA-generalization DAC'23.
- Opened mlkem-native `mlkem/src/native/api.h` at 55fb700f…: the `mlk_ntt_native` contract
  matches notes section H (aliasing, |p|<q in, MLK_NTT_BOUND out, unchanged on fallback; no
  functional equality). Confirmed.
- Opened github.com/xiang-rc/cfntt_ref README and github.com/chipsalliance/adams-bridge README
  plus `formal/ABR_v3.0_Verification_Report.md`.
- Cross-repo claims: pqc-perf-accel PROPOSAL.md section 14.2 (f1cf82b exists locally) and
  pqc-verif-agent RESULTS.md on its `agent` branch (via gh api).
- My own searches (WebSearch, 2026-12-22): (1) "formal verification Kyber ML-KEM hardware
  accelerator RTL equivalence specification proof"; (2) "hardware software co-verification
  cryptographic accelerator driver firmware formal proof SAW Cryptol Verilog"; (3) "OpenTitan
  OTBN formal verification RTL ISA equivalence Kyber Dilithium software verified"; (4) "ILA
  instruction-level abstraction AES accelerator SHA verification case study"; (5) "Cryptol
  specification equivalence checking both C software and FPGA VHDL Verilog hardware
  implementation same spec".

## Issues

1. **major — FoldNTT is listed under the wrong scheme, and the error carries into I1's target.**
   gap-table.md lists FoldNTT as "ML-KEM NTT". The arXiv abstract (2609.06412) says FoldNTT
   redesigns the radix-2 CFNTT core "for the Falcon / FN-DSA prime q = 12289". The CFNTT README
   (github.com/xiang-rc/cfntt_ref) says the case study is N = 1024 with a 14-bit q, aimed at
   Falcon/Dilithium/Saber. ML-KEM (q = 3329, N = 256, incomplete NTT) is not among its
   targets. FoldNTT also says the reference FSM "was never released", so the released CFNTT is
   not a complete core. ideas.md I1 still proposes "ML-KEM (mlkem-native backend slot) + an open
   NTT/poly accelerator (CFNTT, …)". That pairing does not fit: the mlkem-native slot needs an
   ML-KEM NTT. Fix the row and the G1/G5 text ("PQC hardware work (FoldNTT …)"), and either drop
   CFNTT as an ML-KEM target or pair it with a Falcon/FN-DSA software side.

2. **major — Missing: the existing formal verification of Adams Bridge, one of the two named
   open RTL targets.** The repo README links `formal/ABR_v3.0_Verification_Report.md`
   (LUBIS EDA): 19 blocks, 1724 SVA assertions, 569 assumptions. The verified blocks include the
   NTT butterflies, NTT control (CT, ML-DSA), the samplers, the masking splitter/recombiner, and
   the ABR_CTRL KeyVault interface FSM. Also missing is Iskander and Kirah's third paper,
   arXiv 2604.18717 (QANARY "verified 1.17 million cells across 30 modules of the Adams Bridge
   ML-DSA/ML-KEM accelerator"; Lean 4 universal proof). The two papers that are cited (2604.15249,
   2604.20793) are listed under masking only. This bears directly on the gaps:
   - G3 ("seam bugs are found only by testing") is contradicted for at least one PQC
     accelerator: there is industrial formal property checking of its controller/interface
     FSMs.
   - G1/G5 and I1's kill experiment need to say what the LUBIS suite already proves (block
     properties under 569 assumptions, bounded or unbounded) and what remains open: no software
     composition, and no end-to-end functional equality to FIPS 203/204.
   Write a note, add a gap-table row, and restate G3 more narrowly.

3. **major — G2 novelty claim not established against the ILA line.** G2 says "Nobody uses
   the same contract as (a) the software proof's stub and (b) the RTL's refinement target".
   The ILA papers were read as abstracts only, and those abstracts describe close to exactly
   that:
   - ILA-firmware, DAC 2018 (10.1109/dac.2018.8465794): "We model hardware using the ILA …
     integrating hardware behavior with firmware … leverage software verification
     techniques", evaluated on an industry SoC Secure Boot design.
   - ILA TODAES 2018 / arXiv 1801.01114 shows ILA-vs-RTL FSM equivalence checking, with case
     studies "for image processing, machine learning, and cryptography".
   - ILA TODAES 2023 (10.1145/3610292) composes component ILAs through interface
     specifications.
   So gap-table.md's "Crypto: none (ML)" for ILA is wrong: ILA has crypto-accelerator case
   studies. notes.md's "Not applied to crypto KEMs" is accurate but hides this. Read
   DAC'18 and TODAES'18 in full, say exactly what they compose (firmware proof against ILA; ILA
   proved against RTL; is there one theorem?), and restate G2 and I1's "precise difference"
   against them. The likely surviving difference is PQC-scale arithmetic, functional
   equality to a standard spec, and a composed end-to-end statement, but that has to be shown
   from the texts, not assumed.

4. **major — Search coverage and reproducibility fall short of RULES.md.** RULES.md requires
   Google Scholar and OpenAlex, plus arXiv/ePrint/DBLP. Neither Scholar nor DBLP was searched
   (search-log.md, "Other sources"). The blocking is documented honestly. But no substitute
   was tried: the Semantic Scholar API, the dblp XML/JSON API via another host, or the ACM DL
   / IEEE Xplore search pages for DAC, FMCAD, ICCAD, CAV and TCHES proceedings. The ePrint
   coverage rests on WebSearch strings that "were not recorded", so the ePrint search cannot be
   reproduced at all. The raw hit lists (sweep1/2.json, walks.json) sit in a session folder
   that is not in the repo, and that folder is discarded with the container. The walks log
   only counts, with no screening outcome. My five searches turned up issue 2 (Adams Bridge FV,
   QANARY 2604.18717) and Cryptol (issue 5), which the logged process missed. Fix: commit the raw
   hit lists (or their title/DOI lists) and the screening outcome per walk; re-run and log
   ePrint searches with exact strings; try at least one Scholar substitute and DBLP; or, if all
   access fails, put "Scholar/DBLP not searched" in DIGEST.md "Need from advisor" so the advisor
   decides whether the novelty claim can rest on the other sources.

5. **minor — Missing analogue/prior work: one Cryptol spec checked against both software and
   hardware.** Galois/Cryptol (e.g. Browning and Hurd, https://www.gilith.com/papers/sharcs2012.pdf,
   opened) describes checking VHDL implementations (Skein, AES) for equivalence against a Cryptol
   spec, in a product that mixes software and VHDL (Rockwell Collins CEA). SAW later carried this
   to C/LLVM. This is the "one shared specification for both sides" pattern behind RP1/M1. Add it
   to analogues.md (P-a) with what must change: equivalence checking per side, not
   assume-guarantee composition through a command interface. Also consider veri-titan
   (github.com/secure-foundations/veri-titan), the OTBN verification predecessor of Galapagos.

6. **minor — Granite is mischaracterised.** notes.md and gap-table.md say "minimal RISC core".
   The arXiv abstract says Granite proves "the cycle-by-cycle timing of a pipelined RISC design
   —with speculation, precise interrupts, and I/O". The note was marked as read in full. Fix
   the wording; it matters because Granite is the closest leakage-composition work for G4/I3.

7. **minor — Marian FV scope is partly answerable from the abstract.** notes.md and
   gap-table.md flag "scope vs handshakes UNCHECKED". The abstract says invariants on
   "counters … or handshakes are particularly effective", so handshake logic is at least in
   the proof. Update the note. I2's kill experiment then becomes more likely to fire for
   Marian, which should be said.

8. **minor — Unsupported absence claims in G3.** "A-QED-style consistency checks and HW-CBMC
   never targeted them in crypto accelerators" rests on abstracts. A-QED² reports "over 100
   (buggy) versions of a wide variety of HAs" without naming them. Either check the evaluation
   sections or soften to "not found in the abstracts read".

9. **minor — Number mismatches with source files.**
   (a) analogues.md item 7 says the pilot mutation discipline was "66/66 killed". Pilot
   RESULTS.md (pqc-verif-agent, `agent`) says "70 / 70 behave as expected".
   (b) The lab notebook says verify_dois ran "over the 58 DOIs cited in refs/". refs/ contains
   68 unique DOIs, and the notebook records no verify_dois output.
   (c) notes.md E calls the Marian bugs "4 vector-unit bugs (ackfix, fgnt/doneid, wid)", which
   names three. The perf project's PROPOSAL 14.2 also says wid/fgnt were "not [confirmed] on
   unmodified upstream base", and that the item is "pending approval" there. Carry that
   qualifier.

10. **minor — Gap-table rows not tied to a pinned source.** The "Pilot (this lab)" row and notes
    F/E cite sibling repos without a commit hash. The Park'26a/b rows rely on two papers about an
    LLM-authored accelerator, so how representative those seam bugs are should be noted (they
    are evidence that seam bugs exist, not of how often they occur in human-designed RTL).

11. **minor — analogues.md entries are incomplete against the required fields.** Several
    entries lack "what must change" (4, 6, 7) or "applied to PQC already?" (3, 5, 7, 9, 10). The
    analogous queries for ZK and FHE accelerators (A2a/A2b), GPU kernels (A11a) and storage
    firmware (A10a) produced no entries, and nothing says they were screened and found
    irrelevant. State the screening outcome.

12. **minor — STATE.md / DIGEST.md / notebook do not agree with the files.**
    - DIGEST.md is still the 2026-12-18 PAUSED digest; STATE.md says ACTIVE, stage 1.
    - STATE.md "Next actions" lists work already done (notes, analogues, gap table) and points
      to `refs/notes/`, but the notes are in `refs/notes.md`.
    - refs/seed-papers.md says "All read as abstract only" for Parfait/Galapagos-era seeds that
      notes.md now marks as read in full. Add a pointer to notes.md as the current status.

13. **minor — Claim labelling.** notes.md labels read/abstract status well. The gap table's P/T
    entries are "reported by others" claims, many from abstracts only, but the table does not
    show this. Add a column or marker (read / abstract) so a reader can see which P entries
    rest only on an abstract (ILA, 3LA, Erbsen, Casas, Marian FV, A-QED).

## Notes on ideas.md (informational; IDEATION is a later stage)

- I1's closest prior work should also name ILA-firmware DAC'18 + ILA-vs-RTL (issue 3) and the
  Adams Bridge LUBIS suite (issue 2). The kill experiment ("prove one command within 1 h") is a
  real test of feasibility, but not of novelty. The novelty kill is issue 3.
- I1 target pairing: see issue 1. Adams Bridge (ML-KEM mode) + mlkem-native looks like the
  consistent ML-KEM pairing. CFNTT fits Falcon only.

## Response
<!-- Developer: one line per issue: fixed (commit) / rebutted (evidence) / deferred (why, DIGEST.md). -->
1. fixed: notes C and gap table now say Falcon/FN-DSA (q=12289); CFNTT dropped as I1 target; I1 target = Adams Bridge ML-KEM + mlkem-native backend slot (refs/ideas.md).
2. fixed: LUBIS report read (main ef36ef9) and summarised in notes C; QANARY added; Adams Bridge row added to gap table; G1, G3, G5 narrowed accordingly.
3. fixed (narrowed): ILA TODAES read in full via arXiv 1801.01114 (AES case study, hardware side only per its own text); DAC'18 recorded as firmware security co-verification (abstract; PDF host blocked); G2 rewritten to the open part: PQC arithmetic commands + same contract consumed by a C-level KEM proof + composition. Gap table ILA rows corrected.
4. partly fixed, partly deferred: raw hit lists committed (refs/raw/); round-2 WebSearch strings recorded; walk screening rule stated. Semantic Scholar and DBLP tried, both proxy 403; Google Scholar 403/429 from container and the advisor's browser. Deferred to DIGEST "Need from advisor": allow api.semanticscholar.org/dblp.org or run 3 Scholar queries by hand. Per-item screening of earlier walks not recorded (stated as a logging gap).
5. fixed: Cryptol/SAW and veri-titan added as analogues 11-12.
6. fixed: Granite described as pipelined with speculation, interrupts and I/O.
7. fixed: Marian FV note says handshake invariants per abstract (reported by reviewer); exact scope still unchecked.
8. fixed: G3 now says A-QED/HW-CBMC absence is judged from abstracts only; `*` markers in the table.
9. fixed: 70/70 (pilot RESULTS.md at d512e2c); notebook says 68 DOIs with how they were checked; Marian bugs named (ackfix, doneid, fgnt, wid) with the source's caveats.
10. fixed: pilot row pinned to d512e2c, Marian to perf f1cf82b; LLM-authored caveat added for Park'26a/b.
11. fixed: field completion block and screening outcome in refs/analogues.md.
12. fixed: STATE next actions and review line updated; seed-papers points to notes.md; DIGEST.md is rewritten at the end of the session (after slides), as the session procedure says.
13. fixed: `*` marks abstract-only entries in the gap table.
