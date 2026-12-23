# Review: 1-LITERATURE, round 3 (last allowed round)

- Stage: 1-LITERATURE
- Repo / branch / commit reviewed: pqc-end2end-veri, `agent`, fefd669
- Date: 2026-12-23 (file named for the stage's 2026-12-22 review series)
- Reviewer: independent reviewer subagent (fresh context)
- Files reviewed: refs/search-log.md, refs/notes.md, refs/gap-table.md, refs/analogues.md,
  refs/ideas.md, refs/seed-papers.md, refs/raw/{sweep1,sweep2,walks,walks2_uncapped}.json,
  lab-notebook/2026-12-22-01.md, lab-notebook/2026-12-23-01.md, STATE.md, DIGEST.md,
  reviews r1 and r2 with their Responses, CLAUDE.md. Commons RULES.md was read via `gh api`
  this round (sections "Research priority: novelty first" and "Independent review").

## Verdict: REVISE

All ten r2 issues were addressed, and I confirmed the fixes against the sources (details
below). The review is now careful and honest about its limits. One major problem remains.
A public, closely matching prior work is missing: Google's Silver Oak, a Coq development
that co-verifies the OpenTitan AES accelerator hardware with the RISC-V driver that drives
it, with proofs that cross the HW/SW boundary. It changes what I1 can claim as new. It does
not kill G1, because it covers AES, not PQC. No search in the log could have found it: it
is a PLARCH workshop talk plus a GitHub repo with no DOI, and it does not appear in any raw
OpenAlex list. That is exactly the coverage gap that the missing Google Scholar/DBLP search
leaves. The other issues are minor.

This is round 3. Under CLAUDE.md, the open issues now go to DIGEST.md "Need from advisor"
unless they are fixed and answered. Issue 1 can be fixed in under an hour (one note, one
gap-table row, a sentence in G1/G2/I1), and I recommend fixing it before the slides go out.

## What I checked (reproducible)

- r2 fixes. Notes J, the Subramanyan gap-table row, the rewritten G2 and I1, the FireBridge
  note, the Erbsen split, the pilot label, the I2/I3 wording, and the Rinne entry are all
  present. DIGEST.md now has "Need from advisor" item 1 (Scholar/DBLP/Semantic Scholar) with
  three concrete queries. STATE.md reads `review: 1-LITERATURE r2 revise (answered)`, which
  is consistent.
- Uncapped walks (refs/raw/walks2_uncapped.json): 13 papers. I compared forward counts with
  OpenAlex `cited_by_count` today: TCAD'17 25 vs 27, FMCAD'15 35 vs 35, ILA TODAES 90 vs 98,
  Parfait 9 vs 11. These counts are consistent with no cap (the small differences are
  index drift).
- OpenAlex records: 10.1109/TCAD.2017.2764482 (I read the abstract: "enables scalable
  verification of firmware"; evaluation on 8051 + two crypto accelerators; "15 bugs");
  10.1109/FMCAD.2015.7542266; 10.3850/9783981537079_0793 (DATE'16, title matches);
  10.1145/3694715.3695956; 10.1145/3282444; 10.1109/dac.2018.8465794. "High-Assurance
  Post-Quantum Key Exchange" (2026, no DOI) exists in OpenAlex. I could not open
  hdl.handle.net or trepo.tuni.fi (proxy 403).
- arXiv 1801.01114v2 (ILA TODAES) PDF, text extracted. Line ~997: "verification of the 8051
  micro-controller and SHA accelerator, where 8 bugs were found in the RTL model in 8051"
  (this matches notes J). Line ~981: the AES case study is decomposed "by modeling the
  round-level encryption as an uninterpreted function" (see issue 3).
- The Apple Security blog (security.apple.com/blog/formal-verification-corecrypto/, dated
  2026-05-22) was opened. The content matches notes J. It also states two limitations the
  notes omit (issue 4).
- My own searches (WebSearch, 2026-12-23):
  1. "formally verified ML-KEM hardware accelerator and software composed end-to-end proof
     FIPS 203 RTL" (extended): only hobby SVA repos and vendor IP; no composed proof.
  2. "OTBN RTL formal verification against ISA specification Kyber Dilithium assembly
     verified end-to-end": veri-titan, ePrint 2024/1192, and Rosemeyer 2025 (Oxford MSc:
     CHERIoT binary checked against Ibex RTL by k-induction; no crypto).
  3. "Cryptol SAW equivalence Verilog hardware ML-KEM Kyber NTT hardware implementation
     proof": ePrint 2025/1607 (EasyCrypt ML-KEM, software only) and 2026/2726 (ML-KEM FPGA
     multiplier, no formal verification).
  4. "verified NTT hardware Kyber Coq Kami Bluespec Lean proof hardware generator lattice
     cryptography": ePrint 2026/1624 (verified Plantard NTT, C/Jasmin, EasyCrypt; software
     only).
  5. "hardware/software co-verification post-quantum accelerator driver firmware formal
     2026 arXiv": FireBridge, 2602.09410 (LLM HW/SW co-design for Falcon, no proofs).
  6. "Silver Oak Cava Coq verified hardware OpenTitan AES hardware software co-verification":
     found issue 1.
  None of these found a composed SW+RTL proof for a PQC scheme, so G1 as now stated
  (PQC-specific) survives my checks.

## Issues

1. **major: Silver Oak (Google Research) is missing, and it is the closest prior work to
   the "one spec, two proofs, composed" part of G2/I1.**
   - Talk: Blaxill, Grütter, Philipoom, Singh, "Silver Oak: Hardware Software Co-Design and
     Co-Verification in Coq", PLARCH @ PLDI 2023,
     https://pldi23.sigplan.org/details/plarch-2023-papers/23/Silver-Oak-Hardware-Software-Co-Design-and-Co-Verification-in-Coq
     (opened). The abstract says a subset of OpenTitan is specified, implemented and verified
     in Coq "with proofs spanning hardware and software". The AES accelerator is written in
     Cava and the RISC-V driver in Bedrock2; the extracted SystemVerilog and driver were used
     as drop-in replacements on FPGA.
   - Code: https://github.com/project-oak/silveroak (HEAD cccfdb4, README opened): "the AES
     crypto-accelerator block", datapath accelerators.

   So a machine-checked development that links a crypto accelerator's hardware and its
   driver software already exists for a symmetric cipher. It is not in notes.md, the gap
   table, analogues.md or ideas.md. It does not appear in any refs/raw list (I grepped for
   silver/oak/cava; the only "cava" hit is the author name Cavalcante), so the logged process
   could not have found it.

   Required:
   - Add a note: what was verified, tool (Coq/Cava/Bedrock2), level (Coq-generated RTL plus
     driver), and what was left out. Check whether a full paper or report exists, and whether
     the AES proof is a single composed functional theorem or separate HW and SW lemmas.
   - Add a gap-table row.
   - Restate G1/G2 and I1's "precise difference" against Silver Oak. Plausible surviving
     differences:
     (a) PQC/lattice arithmetic commands specified against FIPS 203;
     (b) existing human-written SystemVerilog RTL (Adams Bridge) rather than RTL generated
         from a proof assistant (correct by construction);
     (c) an existing C library (mlkem-native) proved with automated tools (CBMC contracts,
         model checking) rather than Bedrock2 code written for the proof.
     This must be shown, not assumed.
   - Add Silver Oak to the evidence for DIGEST "Need from advisor" item 1. It shows concretely
     that OpenAlex/arXiv/ePrint miss workshop work, so the Scholar/DBLP check matters for the
     novelty claim.

2. **minor: The Subramanyan row overstates the firmware column.** The gap table gives
   FMCAD'15/TCAD'17 "SW: P* (firmware via abstraction)" and "Comp: partial*". The TCAD'17
   abstract says the ILA "enables scalable verification of firmware". Its evaluation reports
   RTL bugs (15) found by checking hardware against the ILA. It does not report a firmware
   proof. DATE'16 is the paper that verifies firmware (information-flow properties). Either
   cite where TCAD'17 verifies firmware, or mark SW as "enabled (not shown in abstract)" and
   move the firmware P* to a DATE'16 row. Also reconcile the bug counts in notes J: "8 RTL
   bugs" per the TODAES summary vs 14/15 per the FMCAD'15/TCAD'17 abstracts. Say which source
   gives which number.

3. **minor: The ILA AES case study abstracts the cipher, and the notes do not say so.** In
   ILA TODAES (arXiv 1801.01114v2, Sec. 5, "AES"), equivalence is decomposed "by modeling the
   round-level encryption as an uninterpreted function". The AES datapath's functional
   correctness was therefore not part of that proof; the proof covers control and data
   movement. notes B and gap-table row "ILA (TODAES'18) ... RTL P" should say this. It
   supports the claim that functional arithmetic correctness against a standard is the open
   part, so it helps the developer, but it must be cited from the text.

4. **minor: The Apple corecrypto entry is labelled stronger than its source.** notes J says
   "(read via fetch summary)". A model summary is not a reading; label it "vendor blog,
   reported by others". The gap table gives "P (C, asm vs FIPS)" with no qualifier. The blog
   itself states that (a) the compiler is trusted and (b) SAW does not cover all ML-DSA
   message sizes, which rely on testing (the core permutation subroutine is verified). Add
   both caveats.

5. **minor: The Rinne thesis screening verdict is unsupported.** notes J says "not formal per
   its record title". The title is "Implementation and Verification of a FIPS
   203-Compatible Number Theoretic Transform on a Field-Programmable Gate Array", so the
   title cannot show the verification is informal. Label it "unscreened beyond title; host
   blocked", or read the abstract from another mirror.

6. **minor: The round-3 screening is only partly recorded.** search-log round 3 screened
   forward hits by title keywords (60 matches). It does not say whether the backward lists
   of the 13 uncapped walks were screened. Near-miss items are not listed, although r2 issue
   2 asked for "the screening outcome for the hits that are kept or near-miss". Two of the
   newly noted items, the ISVLSI'25 Rust HW/SW co-verification paper and the HOST'26 TEE
   firmware paper, have no DOI/URL and no notes entry. Add identifiers and a one-line
   verdict each, and state the backward-screening outcome.

7. **minor: Recent verified ML-KEM software is missing from notes F (our side).**
   - ePrint 2025/1607 (https://eprint.iacr.org/2025/1607, opened): EasyCrypt with circuit
     reasoning, verified Jasmin ML-KEM at near-fastest x86-64 speed.
   - ePrint 2026/1624 (https://eprint.iacr.org/2026/1624, opened): code-generated verified
     Plantard NTT for ML-KEM/ML-DSA/FN-DSA, linked to the formosa-mlkem spec.
   - formosa-mlkem appears only in the search log.
   These do not affect G1, but they are the state of the art for the software half and are
   alternative software targets or specs for I1. Separately, Rosemeyer 2025 (Oxford MSc,
   https://www.cs.ox.ac.uk/tom.melham/grads/Rosemeyer-2025-FVC, opened) checks compiled
   binary code directly against cycle-accurate Ibex RTL with k-induction. It is a cheap
   analogue for P-a ("software proved on the RTL itself").

8. **minor: Editorial problems in the gap table and ideas.**
   (a) G2 says "Narrowed after reviews r1 and r2" and then repeats "Narrowed after review r1:
   ILA already gives..." in the middle of the paragraph. Merge the two.
   (b) I1 says Adams Bridge is "Apache-2.0 per its paper". The license was confirmed from the
   repo's LICENSE file (r2). Cite the file, not the paper.

9. **minor: Review-round bookkeeping in the lab notebook.** Commons RULES.md says: "Record
   each review round in the lab notebook (verdict, number of issues, commit)". The
   2026-12-23-01 entry gives the verdicts and the major counts, but not the total issue
   counts (13 and 10). It does not give the commit that answered r2 (081a444, fefd669).
   Add them when r3 is recorded.

## Status of r2 issues

- Fixed and checked: 1, 3, 4, 6, 7, 8 and 9.
- Fixed and checked, with residual minors raised above: 2 (cap disclosed; uncapped walks
  committed and plausible against OpenAlex counts; partial screening record, see issue 6;
  Knox not walked because OpenAlex has no record I could find either, which I accept),
  5 (Apple added; labelling, see issue 4) and 10 (Rinne screened; verdict wording, see
  issue 5).

## Claim labelling and citations (all stages)

The notes mark read vs abstract consistently, and gap-table `*` markers are used. Every DOI
or URL I spot-checked this round resolves and matches its description, apart from issues 2-5
above. The STATE.md, DIGEST.md and notebook claims (68 queries, 11 capped + 13 uncapped
walks, the read-in-full list) agree with the files.

## Response
<!-- Developer: one line per issue: fixed (commit) / rebutted (evidence) / deferred (why, DIGEST.md). -->
- Major (Silver Oak): fixed: repo read at cccfdb4 (end-to-end SHA-256 theorem, Admitted hardware lemmas noted), notes K, gap-table row, G2 and I1 restated against it.
- Subramanyan firmware P*: fixed (now "enabled", DATE'16 did firmware); bug-count discrepancy recorded.
- ILA AES uninterpreted rounds: fixed (notes K).
- Apple label and caveats: fixed (notes K).
- Rinne: fixed (formal status unknown, host blocked).
- Round-3 screening scope, near-miss DOIs: fixed (search-log round 4).
- ePrint 2025/1607, 2026/1624: noted as context (not opened); Rosemeyer 2025 analogue: deferred, logged in DIGEST.
- G2 duplicate text: fixed. Adams Bridge license: fixed (LICENSE file, Apache-2.0).
- Notebook round counts and commits: fixed.
- Process: third round without pass; open items in DIGEST "Need from advisor".
