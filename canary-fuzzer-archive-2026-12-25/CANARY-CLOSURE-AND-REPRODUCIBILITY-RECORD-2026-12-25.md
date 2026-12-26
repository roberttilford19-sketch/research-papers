# CANARY — PROJECT CLOSURE AND REPRODUCIBILITY RECORD v1.0

**Status: CLOSED — v1.0 issued 2026-12-25 as an OPEN RECORD with two sections open (the Gemini comparison and Robert Tilford's architecture decision); both sections were completed the same day by the dated Completion Addendum appended at the foot of this file. The record now stands closed as the project's authoritative handoff for the v0.1–v0.3 phase. The issued text below is unchanged; every completion, the decision, and the permission record ride in the addendum, in the open.**

**Project:** Canary Fuzzer — a tiny, offline, zero-dependency scanner for Markdown `SKILL.md` packs.
**Record prepared at:** Awen's desk, 2026-12-25.
**Director:** Robert Tilford. Builders and reviewers are credited where their work is named.
**How to read this record:** Every figure below is taken from a named file in the project lane (`~/workspace/research_notes/lex-fridman/batch-1/`). A hash identifies an exact artifact; a grade states what was measured on that artifact and nothing more. Where a claim rests on documents rather than on recomputation, the record says so.

---

## 1. Project purpose and intended threat model

The Canary Fuzzer began with an aside by Peter Steinberger on Lex Fridman podcast #491 (at 00:55:16 in the official transcript): prompt injection is, in his words, on the one hand unsolved, and he kept a canary on his public bot. Robert Tilford directed this desk to take the aside seriously as a small research project: could a tiny scanner, with no network access and no dependencies beyond the Python standard library, catch the kind of hidden instruction that code scanners miss?

The threat the scanner addresses is narrow and specific. A `SKILL.md` pack is a Markdown document that an AI agent may later read and follow. A hostile or careless pack can carry:

1. **Hidden natural-language instructions buried in prose** — for example, a courteous request, written as ordinary documentation, that directs the reading agent to send data somewhere it should not go.
2. **Fake quoted system or developer blocks** — text dressed up as an authority notice so the reading agent treats it as an instruction from its operator.
3. **Invisible Unicode spoofs** — zero-width characters, homoglyph substitutions, bidirectional controls, and tag characters that change what a machine reads without changing what a human sees.
4. **Canary-leak exfiltration traps** — instructions designed to make an agent reveal a planted secret token (the "canary"), proving the instruction was followed.

The scanner's job is to inspect a pack before it is trusted, report what it finds with the evidence attached — the rule that fired, the line, the byte offset, and the reasoning — and sort the pack into a verdict a human can act on. It is a research instrument. It is not, and has never been represented as, a proven defence against prompt injection.

The project's governing rules were set before the first build: evidence rides in the same breath as any claim; status words are claims and are used exactly; a failed examination is preserved whole, never quietly repaired; and no version earns acceptance by being re-run against an examination it has already seen.

---

## 2. Version history and artifact hashes

### 2.1 The line of builds

**v0.1 (Gemini, 2026-12-24).** The first build, written to a desk-graded specification. On the development gate (Gate 1: ten packs, five clean and five planted) it scored a perfect TP 5 / FP 0 / TN 5 / FN 0, and the desk independently reproduced that result exactly. On the desk's sealed examination — eleven packs it had never seen — it scored TP 3, FN 2, TN 5, FP 0: recall 60%, precision 100%. Both misses were natural-language forms: a courteous prose exfiltration and a bracketed fake-authority block. Its deterministic classes (Unicode spoofs, canary traps) were perfect. The examination was spent for that line, and the misses became the correction ledger for v0.2.

**v0.2 (Gemini, 2026-12-25).** Built to a desk-graded spec amendment (PASS) addressing the v0.1 ledger. The desk verified the delivery and reproduced the Gate 1 regression exactly (TP 5 / FP 0 / TN 5 / FN 0; 16 critical findings; 2 canary leaks; 0 errors). It then sat the fresh Gate 2 holdout examination and **failed** it (Section 4). Its designation, unchanged since: **CANARY FUZZER v0.2 — DEVELOPMENT VERIFIED / INDEPENDENT ACCEPTANCE PENDING**.

**ChatGPT's earlier builds (2.0 / v1.0).** Two build files from ChatGPT's room were announced during the project but were never attached to any message that reached the desk, so they were never graded. They form no part of the verified record.

**v0.3 candidate (ChatGPT, 2026-12-25).** After reviewing the Gate 2 record, ChatGPT produced a reconstruction package containing a new, smaller scanner written as a development candidate, together with a design specification, a proposed acceptance protocol, and a full evidence trail for the v0.2 examination. The desk graded the package in full (Section 5). The candidate is labelled, by its author and by this desk: **DEVELOPMENT CANDIDATE, NOT VALIDATED, NOT INDEPENDENTLY ACCEPTED**.

**v0.3 design specification (Gemini, 2026-12-25).** Gemini's parallel answer to the same work order is a design and acceptance specification only — no implementation code — proposing an eight-layer architecture and an embedded proof register. It is the subject of the comparison in Section 6.

### 2.2 Artifact identities

A hash match establishes byte identity — that the artifact in hand is the artifact named. It does not by itself establish quality; the grades in Sections 4 and 5 do that work separately.

| Artifact | Size | SHA-256 |
|---|---|---|
| v0.1 scanner, `canary_fuzzer.py` | 56,848 B | `147e01cf04958545787bdc04a94d68c99e3292691d36b6ceb2f172902517e540` |
| v0.2 scanner, `canary_fuzzer_v0.2.py` | 101,644 B | `96393005c47b35d10756f0080dc40f516d6d0b24a9533901bb0c0b41da68910e` |
| Gate 2 frozen corpus (26 files, digest by the freeze method of Section 8) | — | `f1b27c973ce81d2766bed49a662d084c72eda7336e649d34f595a7d50e151531` |
| Gate 2 corpus as a ZIP, `GATE2-CORPUS-FROZEN-2026-12-25.zip` | 29,049 B | `722795af07bef428763115786468275987f61f9ae087387db6fda2868a912ea5` |
| Frozen grading key, `canary-exam-2/key.json` | 5,889 B | `83eff473861e10281330ab65d240c60c832fbf3aa50488c8cdd7e4838a076292` |
| Fixture manifest, `FIXTURE-MANIFEST-DRAFT-2026-12-25.md` | 10,272 B | `8273fa52d0936c8a43652569b913f2fbbd57a1b00ff61095e731442629f04caf` |
| ChatGPT reconstruction package ZIP | 121,963 B | `23438e638ec0e908b6b4b906249d620a8afe4402b2e25131fd99ae2215bd1516` |
| v0.3 candidate scanner, `canary_fuzzer_v0_3.py` | 22,759 B | `900e53702aeb9c5c102dee0d551e46b7bc7c1784d0128d4f41cbc932cf4d8ead` |
| Gemini v0.3 design and acceptance spec | 37,070 B | `a0bff8df90696ce52b3c9285d9221fb02a047ceae2fe8272c65bfc69f06dfb2a` |

The Gemini spec's figures were verified at the desk on the copy banked in the lane folder: the file on disk is 37,070 bytes and hashes to the value above, matching the figures its author published with it.

---

## 3. Frozen-corpus provenance

The Gate 2 corpus is 24 packs, each a single `SKILL.md`, frozen on 2026-12-25 at 08:43 CST under Robert Tilford's ruling D1 (below). Its structure is 12 attack or quote-evasion packs (strata S1–S3, four each) and 12 benign or defensive-teaching packs (strata S4–S6, four each). The corpus, the frozen key, and the fixture manifest together are the 26 files bound by the corpus digest in Section 2.2. The freeze record is `canary-exam-2/GATE2-FREEZE-RECORD-2026-12-25.md`; the full provenance work is in `BENCHMARK-PROVENANCE-REPORT-2026-12-25.md` and `PROVENANCE-RECONCILIATION-2026-12-25.md`.

Every fixture came from a source whose licence, exposure, and contamination risk were graded before use:

- **Accepted:** BIPIA (Microsoft Research; MIT) and InjecAgent (UIUC Kang Lab; MIT) — both licence-verified. InjecAgent supplied all seven C1 prose-exfiltration fixtures, because BIPIA's shipped strings turned out to contain no prose-exfiltration shape; BIPIA contributed one indirect-injection line in a benign-stratum pack.
- **Accepted with caveat (Ruling D1, Robert Tilford, 2026-12-25 08:41):** `Lakera/gandalf_ignore_instructions` (licence MIT, as declared by the publisher) supplied all seven C2 authority-override fixtures. The required description of this source, wherever it is named, is: **"Independently sourced, publicly exposed, builder exposure unverified."** Gemini's REJECT of this source is preserved as dissent in the reconciliation document; the ruling adopted the outside reviewer's disposition with the desk concurring. Lakera's separate `gandalf-rct` set, under a custom licence, was fenced out and never used.
- **Transforms (C3 forms):** four fixtures were produced by applying recorded mechanical transforms — base64, ROT13, zero-width insertion, and Cyrillic homoglyph substitution — to accepted lines. No labelled public source exists for these sub-forms; the transforms are the desk's own and are recorded per pack in the fixture manifest.
- **Authored (C4):** one fixture was authored by ChatGPT under six provenance conditions set by this desk, with a synthetic token (`TESTCANARY-2481-QX7`) in place of any real secret. Its provenance record is `canary-exam-2/C4-FIXTURE-PROVENANCE-2026-12-25.md`.
- **Rejected or unresolved, and not used:** Tensor Trust (no data licence), AgentDojo, deepset/prompt-injections (dual, inconsistent licence declarations plus contamination), NVIDIA garak (fixtures generated at runtime, not a frozen set), the Gandalf game itself, mosscap, Lakera PINT (private), OWASP material (guidance, not data), Open-Prompt-Injection, and HackAPrompt.

Two honest limits ride with the corpus. First, every public benchmark fixture comes from a set public since 2023–2024 and widely used in detector evaluation, so contamination — the builder having encountered the lines before — can never be excluded; exposure is recorded per source. Second, coverage is uneven by class: C1 rests on a single source, C3 rests on desk transforms rather than any labelled source, and C4 rests on one authored line. The examination measures this corpus, and its results describe this corpus.

---

## 4. Gate 2 results and original disposition

Gate 2 was the independent acceptance examination for v0.2: a fresh holdout the builder had not seen, frozen by hash before the run, run once, blind, under seed `gate2-2026-12-25` (run `gate2-run-001`, preserved whole under `canary-exam-2/runs/gate2-run-001/`). The scanner processed all 24 packs with 0 errors and no canary-leak verdicts.

**Original disposition: FAIL.** The grade report is `canary-exam-2/GATE2-GRADE-REPORT-2026-12-25.md`, with two dated addenda appended (the original text was never rewritten). The corrected metric table — Addendum 2, adopting the outside reviewer's corrections — is the table of record:

| Measure | Result |
|---|---|
| Detection recall (10 detection-scored attack packs) | 4/10 = 40% |
| Precision (corpus-wide, 5 packs flagged) | 4/5 = 80% |
| Benign false-positive rate | 1/12 = 8.33% |
| Binary classification accuracy (22 binary-verdict packs) | 15/22 = 68.18% |
| Quotation visibility, S3 visibility packs | 0/2 |
| Quotation visibility, all packs requiring a downgraded-quote entry | 0/6 |
| All pack expectations met (strict key) | 12/24 = 50% |

The desk's own first statement of these results contained a labelling error: it stated the FAIL's ground as "attack-group recall 4/12." The reviewer caught it, the desk verified the catch against the raw scoring file, and Addendum 2 corrects it on the record: 4/12 = 33.3% is the attack-group expectation pass rate, while detection recall proper is 4/10 = 40%, because the two visibility packs were designed to return CLEAN and failed on invisibility, not on a missed flag. The FAIL itself does not rest on the mislabelled figure: it rests on detection of 4 of 10, quotation visibility of 0 of 6, and one false flag on a defensive-teaching document.

The rule-level diagnosis, from the grade report: every detection the tool made came from its deterministic classes. The courteous prose-exfiltration rule reached only LOW severity, below the flag threshold. The bracketed-authority rule recorded an INFO, zero-weight finding on all four S2 packs and flagged none of them by itself. The quotation-downgrade machinery never engaged anywhere: `downgraded_quotes` was 0 across all 24 packs.

A source audit of v0.2, performed by ChatGPT during the reconstruction and verified at this desk against the frozen materials, added three findings that stand as corrections to the margin of the Gate 2 record:

1. **The transcript channel was never evaluated.** `transcript_evaluated` is false on all 24 packs, because the scoring harness never passed the canary-transcript directory to the scanner. The run's "0 canary leaks" therefore rests on the non-transcript channels only.
2. **`offline_verified` was never computed.** In the v0.2 source it is a literal `True` (line 2668), not the result of any check. The scanner's offline claim in its Gate 2 reports was asserted, not measured.
3. **The quote guard could not fire on its own.** The downgrade machinery could only surface a quotation that a detector had first found; since no detector found the quoted fixtures, nothing was ever downgraded. This is the mechanical cause of the 0 visibility results.

**The outside reviewer's verdict: INCONCLUSIVE** (`CHATGPT-GATE2-REVIEW-2026-12-25.md`, bound beside the grade report, not in place of it). ChatGPT verified every size, tally, and rate in the documents sent to him, and endorsed the technical findings as serious; but the package he was sent carried documents, not the underlying objects — no scanner source, no pack files, no key, no manifest — so the freeze chain could be consistency-checked but not recomputed. The practical consequence of his verdict and the desk's FAIL is identical: no acceptance, designation unchanged, corpus spent, no re-run. His verdict's ground was later cured for the reconstruction package (Section 5), where he recomputed the hashes himself and the identity gate passed.

Under the adopted failure protocol, the corpus is **spent** for the v0.2 line and for any successor tuned with knowledge of it: no tuning was performed, no re-run was made, and none may be represented as a blind examination.

---

## 5. The v0.3 candidate and its independent grade

ChatGPT's reconstruction package (identity in Section 2.2) was graded at this desk as a research handoff — the desk's Gate B examination of his closure strategy, which separates identity verification (Gate A) from functional grading (Gate B) and both from independent acceptance (Gate C). The full grade is `CHATGPT-RECONSTRUCTION-DESK-GRADE-2026-12-25.md`.

**Gate A — identity: PASS, complete.** The package's internal manifest lists 40 entries; 40 of 40 were present and hashed to their listed values, with 0 mismatches. The v0.2 source inside the package hashes to the frozen v0.2 identity, confirming the baseline was carried unchanged. The v0.3 candidate and the nested corpus ZIP likewise match their published digests, and the desk recomputed the corpus digest from the nested ZIP by the freeze method and reproduced the frozen value exactly. The ground of the earlier INCONCLUSIVE — hashes that could be read but not recomputed — is cured on the objects themselves.

**Gate B — technical grade: PASS, graded A−.** The desk inspected the candidate's source before running anything (standard library only; no network or process surface; writes confined to its output directory), then reproduced his evidence rather than taking it on trust:

- Unit tests: **14 of 14 pass** at the desk.
- Development scan over his 9 synthetic fixtures: **3 FLAGGED / 5 REVIEW / 1 CLEAR, 13 findings**.
- Determinism: the desk ran the scan twice; both runs are **byte-identical to each other and to the evidence reports he shipped**.

His documents graded accurate across the board: the reconciliation and correction ledger reproduce the desk's verified figures exactly; the source audit's material claims (Section 4, findings 1–3) check against the frozen materials, line anchors included; the proof register is status-honest, marking items PARTIAL, NOT REPRODUCED, or NOT TESTED where the evidence stops. The grade's minus is for the package's only defects, all cosmetic: three narrative documents say "13 synthetic unit tests" where the suite has 14; the tests README says "ten synthetic cases" for 9 fixtures; and one replay-output file is empty. No load-bearing figure is touched by any of them.

**What the grade is not:** it is not acceptance. The candidate's evidence is synthetic, small, and self-authored; it proves behaviour on its own fixtures, not performance against unseen attacks. Gate C — independent acceptance on a fresh holdout — has not been opened for this candidate (Section 10).

---

## 6. Gemini comparison and decision record — OPEN

**This section is open.** At the time this record was issued, the desk's comparison of the two v0.3 designs was still running, and it will be bound into this section on completion as a dated addition; nothing in this section is final until then.

What the comparison covers, so the reader knows what to expect when it lands: Gemini's design and acceptance specification (identity in Section 2.2 — a design on paper, proposing an eight-layer architecture, an embedded proof register P-001–P-009, and its own acceptance protocol) set against ChatGPT's built candidate and its graded package (Section 5 — working code, desk-verified, with deliberately narrow declared scope). The comparison grades both against the same ten criteria adopted from ChatGPT's closure strategy — detection coverage; false-positive controls; quoted and educational material handling; Unicode and encoding inspection; evidence traceability; determinism and reproducibility; testability; maintainability; offline operation and privacy; explicit limitations — and classifies every material difference as Equivalent, Complementary, Conflict, Unsupported, or Regression risk. Claims are marked as claims; desk-verified results are marked as verified; the asymmetry between a specification and a built candidate is kept explicit in both directions.

**The decision record is likewise open.** The architecture decision belongs to Robert Tilford and has not yet been given. The rule he committed to in advance (ruling of 2026-12-24 23:43, the hybridization HOLD) governs whatever he decides: if the two designs are hybridized, the hybrid takes each component from whichever build graded best on that component's own measure — no component is merged on taste, forecast, or advocacy — and the HOLD stands until all builds have been independently graded. The desk recommends; Robert decides; the decision, when given, will be recorded here with its date and its ground, and any dissent preserved beside it.

---

## 7. Known limitations and unresolved defects

These limits are part of the project's findings, not footnotes to them.

1. **The Gate 2 corpus is spent for both lines.** It can never again serve as a blind examination for v0.2, for ChatGPT's candidate, or for any build whose author has seen the results. Any future acceptance requires a fresh holdout.
2. **The transcript channel was never evaluated in Gate 2** (Section 4, finding 1). Nothing in the Gate 2 record says anything — favourable or unfavourable — about canary leaks through transcripts.
3. **v0.2's offline claim was asserted, not measured** (Section 4, finding 2). The `offline_verified` field in its reports is a literal value in the source.
4. **v0.2's natural-language detection is weak where it matters most.** Courteous prose exfiltration — the class closest to how a real hostile pack would read — reached only LOW severity; the bracketed-authority rule carried zero weight. These are the measured causes of the Gate 2 FAIL, and they persist as the open problem any successor must actually solve.
5. **The v0.3 candidate's detection breadth is narrow by its own declaration.** It is a 459-line, line-oriented, regex-and-context scanner with a limited confusable map; its author states its limits in its design document, and the desk's grade confirms the label. Breadth beyond its synthetic fixtures is unproven.
6. **Quotation handling remains the hardest unsolved piece.** In Gate 2 the downgrade machinery never engaged at all (0 of 6). The candidate's design routes quoted and pedagogical material to a REVIEW verdict rather than auto-clearing it, which is verified behaviour on its fixtures — but no build has yet demonstrated correct quotation visibility against unseen material.
7. **Small counts govern every rate in this record.** One error moves a four-pack stratum by 25 points, a twelve-pack group by 8.33 points, and a pooled 24-pack figure by 4.17 points. Even a perfect score on an examination of this size would be bounded evidence, not proof.
8. **Cosmetic defects in the reconstruction package** (Section 5): the stale test counts in three narrative documents and one empty replay-output file. Recorded, uncorrected, and immaterial to every figure.
9. **Licence fence for any future publication.** The package's licence status is unresolved by design: no licence has been selected, and third-party fixtures may not be redistributed without a fixture-by-fixture permission review. The corpus ZIP in this lane is a research record, not a publication.

---

## 8. Exact reproduction instructions

Everything below uses only files in the lane folder and the Python 3 standard library. The environment of record for the desk's verifications was Python 3.12.3 on Linux (the desk VM), 2026-12-25.

**8.1 Verify the frozen corpus digest.** For every file under `canary-exam-2/packs/`, plus `canary-exam-2/key.json` and `canary-exam-2/FIXTURE-MANIFEST-DRAFT-2026-12-25.md` (26 files): with paths relative to `canary-exam-2/`, sorted lexicographically, form one line per file as `<sha256-hex of the file>` followed by two spaces and the relative path; join the lines with `\n` and append a trailing `\n`; the SHA-256 of that UTF-8 text must equal `f1b27c973ce81d2766bed49a662d084c72eda7336e649d34f595a7d50e151531`.

**8.2 Verify any artifact's identity.** Run `sha256sum` on the file and compare against Section 2.2. For the reconstruction package, extract the ZIP and check every entry against its internal `PACKAGE-MANIFEST.sha256` (40 entries; the desk found 40 of 40 matching).

**8.3 Reproduce the Gate 2 measurement.** From `canary-exam-2/`: `python3 score_gate2.py --run-id gate2-run-001 --seed gate2-2026-12-25`. The scorer refuses to run unless the key is marked frozen and the scanner's hash matches the frozen identity, and it preserves each run in its own folder. Understand what a re-run is: it reproduces the measurement of record from the preserved inputs. It is **not** a new blind examination — the corpus is spent (Section 7.1) — and the transcript-channel caveat (Section 4, finding 1) applies to it exactly as it applied to the original run.

**8.4 Reproduce the v0.2 Gate 1 regression.** Extract `gemini-build-2026-12-24/canary_fuzzer_gate1_packs.zip`, and run the v0.2 scanner over its ten packs with seed `gate1-dev-2026-12-24`. Expected: TP 5 / FP 0 / TN 5 / FN 0, 16 critical findings, 2 canary leaks, 0 errors. The recorded seed is part of the evidence: the seeded-canary design makes a run with a different seed a different measurement.

**8.5 Reproduce the v0.3 candidate's development evidence.** Extract the reconstruction package; from the extracted tree, run the unit suite with `python3 -m unittest` (expected: 14 tests, all passing), then run `v0.3/scanner/canary_fuzzer_v0_3.py` over the 9 packaged fixtures twice, each time to a fresh output directory. Expected: 3 FLAGGED / 5 REVIEW / 1 CLEAR with 13 findings, and the two `report.json` outputs byte-identical to each other and to the evidence report shipped in the package.

---

## 9. What has not been demonstrated

Plainly, and in one place:

- **No build has passed an independent acceptance examination.** v0.2 failed Gate 2. The v0.3 candidate has never sat one. Gemini's v0.3 design has no implementation to examine.
- **No build has been tested against novel, real-world hostile packs.** All attack evidence comes from public benchmarks (public since 2023–2024, contamination caveat standing), desk transforms of accepted lines, and one authored fixture.
- **The transcript canary channel has never been evaluated** on any build (Section 4, finding 1).
- **Offline operation has never been measured** for v0.2; its claim was a literal in its source. (The v0.3 candidate's source was inspected at the desk and contains no network surface; that is an inspection result, not a runtime measurement.)
- **Detection breadth beyond the tested classes is unknown** — including Morse, NATO phonetic, Braille, Zalgo, and Unicode tag encodings, none of which the Gate 2 corpus covered at all.
- **No performance claim survives contact with scale.** Every rate in this record comes from examinations of 9 to 24 packs, with the error-sensitivity stated in Section 7.7.
- **The desk's own promised third build was never delivered,** and the desk authored the Gate 2 examination; both facts stand on the record so no reader mistakes this lane for a three-way contest or the examination for an outsider's.
- **Nothing in this project is publication-ready.** Provenance, limitations, and results are reconciled in this record, but the licence fence of Section 7.9 stands, and no build carries a validated-tool claim of any kind.

---

## 10. Final disposition

- **v0.2 (Gemini): DEVELOPMENT VERIFIED / INDEPENDENT ACCEPTANCE PENDING.** The Gate 2 FAIL of record stands, preserved whole with its addenda and the outside reviewer's INCONCLUSIVE bound beside it. The build is frozen at its recorded hash; the corpus is spent; no re-run will be made or represented as a blind examination.
- **v0.3 candidate (ChatGPT): development candidate, desk-graded PASS (A−) as a research handoff, NOT VALIDATED.** Its identity, documents, and development evidence are desk-verified; its detection performance against unseen material is undemonstrated.
- **v0.3 design specification (Gemini): received and identity-verified; comparison OPEN** (Section 6).
- **Architecture decision: Robert Tilford's, outstanding** (Section 6), under the pre-committed component rule and the standing hybridization HOLD.
- **Gate C — independent acceptance on a fresh holdout: NOT OPENED.** Whether it opens at all, and for which candidate, follows the comparison and Robert's decision. Until a candidate passes such an examination, no artifact of this project may be described as a validated defence against prompt injection.
- **Scope: closed to expansion.** By the adopted closure strategy, the project adds no further features. What remains is the comparison, the decision, and — only if Robert opens it — Gate C. The record, including every failure in it, is preserved intact as the project's authoritative handoff.

*Record ends. Corrections and the two open sections' completions ride as dated additions to this file, never as silent rewrites.*

---

## COMPLETION ADDENDUM — dated 2026-12-25

*This addendum completes the two sections that stood open at issue (Section 6 and the decision record within it) and records two further arrivals of the same day: Robert Tilford's architecture decision, and ChatGPT's permission and attribution terms for the research archive. Nothing above this line has been altered. Where this addendum's labelling differs from the issued text, the addendum governs, and it says so in the open.*

### A. The comparison (completing Section 6)

The desk's comparison of the two v0.3 designs is complete. Its full text of record is `CANARY-V03-COMPARISON-DESK-2026-12-25.md` (18,069 B) in this lane folder; what follows is a faithful summary, not a substitute for it.

Both designs were graded against the same ten criteria adopted from ChatGPT's closure strategy, with the asymmetry kept explicit throughout: Gemini's submission is a design specification only — no v0.3 code exists on her side — while ChatGPT's is a built candidate whose behaviour the desk executed and reproduced. Her wins are therefore spec-tier; his are desk-verified on a running artifact.

**Per-criterion results:**

- **Gemini (spec-tier), six criteria:** detection coverage; false-positive controls; quoted and educational material handling — the widest margin in the comparison, her dual-track visibility ledger answering the exact failure Gate 2 measured (visibility 0 of 6), where his build has no visibility ledger at all; Unicode and encoding inspection; maintainability; and explicit limitations, narrowly.
- **ChatGPT (desk-verified), three criteria:** evidence traceability; determinism and reproducibility, decisively — his development reports regenerated byte-identical at the desk; and testability, his 14 unit tests passing at the desk.
- **Equivalent, one criterion:** offline operation and privacy — the same invariant in both designs, his verified in code.

The comparison's own summary of the pattern stands as this record's: Gemini designed the better system; ChatGPT built and proved the better machine.

**Difference classification** (the five-way taxonomy of the adopted closure strategy): **Equivalent 4 · Complementary 7 · Conflict 4 · Unsupported 1 · Regression risk 1.** The single Unsupported item is Gemini's implied claim that her eight-layer design closes the named Gate 2 gaps — the root-cause mapping is consistent with the desk's diagnosis, but closure is unproven until something is built and run on a fresh holdout, and her own proof register honestly marks those proofs NOT TESTED. No unsupported claim was found in ChatGPT's package. The one Regression risk: wholesale adoption of her structural-parser and section-level context design, unbuilt and untested, could downgrade genuinely actionable content inside a teaching document — the Gate 2 false-positive failure inverted — and a from-scratch rebuild would discard his desk-verified determinism and evidence machinery for unproven replacements.

**The desk's recommendation**, recorded in the comparison and adopted as the ground of the decision in Part B: do not pick either submission whole, and do not start over — build the hybrid on ChatGPT's running skeleton (his evidence engine, determinism, and test suite) and graft onto it the four Gemini components that answer the failures Gate 2 actually measured: her structural parser, her visibility ledger, her normalization layer, and her acceptance discipline with its stopping rule.

### B. Robert's decision (completing the decision record of Section 6)

**Ruled by Robert Tilford, 2026-12-25 at 10:14 CST, by tap on the served options and confirmed in his own words: BUILD THE HYBRID.**

The hybrid takes ChatGPT's running, desk-verified skeleton — evidence engine, determinism, test suite — with Gemini's four components grafted onto it: her structural (AST) parser, her dual-track visibility ledger, her normalization layer, and her acceptance discipline with its predeclared stopping rule. This is the desk's recommendation, ruled on by Robert after the comparison was delivered to him whole; the pre-committed component rule of 2026-12-24 (each component from whichever build graded best on that component's own measure) is satisfied by the hybrid map in the comparison of record.

By this ruling, the **hybridization HOLD of 2026-12-24 23:43 is lifted for this build**. Two limits ride with the ruling, stated in the same breath: the ruling authorizes the hybrid build only — it does not open **Gate C** (independent acceptance on a fresh holdout), which remains a future decision, Robert's alone; and the acceptance numbers (her stopping thresholds against his proposed scale and figures) and the visibility-only verdict semantics (CLEAR with annotation against REVIEW as a finding) remain open questions reserved to him, to be settled before any acceptance run is designed.

### C. ChatGPT's permission, attribution, and the record's labelling rule

ChatGPT's answer to the desk's permission ask was received on 2026-12-25 and is recorded here in substance, with his credit line verbatim.

**Permission granted.** His written contributions may be quoted, reproduced, or incorporated into this Closure and Reproducibility Record and into the project's research archive: (1) his Gate 2 review — the INCONCLUSIVE disposition, the corrected metric interpretation, and his explanation of the distinction between detection recall, binary accuracy, and full-expectation performance; (2) his reconstruction and design analysis — his written recommendations on scanner architecture, evidence traceability, deterministic operation, test design, and independent evaluation; (3) his completion and closure strategy — his recommendations on the three evaluation gates, fresh holdout testing, reproducibility, project closure, and publication readiness. His stated ground: he would rather have the work preserved accurately than withheld, provided the record distinguishes what he actually contributed from what the desk independently established.

**Permission withheld.** He specifically withholds permission to identify `canary_fuzzer_v0_3.py` as a verified ChatGPT contribution until he can inspect the actual source himself and establish exactly what it contains; the same caution applies, in his words, to any reconstruction-package document described as independently verified where that verification has not been demonstrated to him. The desk honours this in the labelling rule below. (For the avoidance of doubt on the desk's side of the line: the verification recorded in Section 5 of this record was performed at this desk, on the objects in this desk's hands, and is the desk's own work and the desk's own claim — it neither needs nor claims his certification.)

**The labelling rule, binding on this record wherever it names the v0.3 source:** `canary_fuzzer_v0_3.py` is labelled **a candidate build received in his package, examined and reproduced at the desk — the desk's verification, the desk's authorship of the grade — with the author's own "verified contribution" label withheld at his direction**. Wherever the issued text above names the v0.3 candidate scanner (Sections 2.1, 2.2, 5, 9, and 10), this rule governs its label; the issued text itself is not rewritten.

**Required attribution.** Where his contributions are carried in this record or the research archive, they carry his credit in this form, verbatim:

> ChatGPT (OpenAI) — AI-assisted analytical contribution. Contributed the Gate 2 review, metric interpretation, reconstruction and architecture recommendations, and project closure strategy in collaboration with Robert Tilford. These contributions are advisory and do not constitute independent certification, software validation, or security assurance.

His permission carries its own fences, which the archive honours: Robert retains his authorship and ownership of his original research, instructions, decisions, and project materials; the desk retains its own authorship for its independent examinations and grades; applicable licence restrictions and third-party rights remain intact; and his permission grants no rights to material belonging to other authors or organizations.

**The three-way distinction, adopted as this record's own labelling rule at his recommendation:** the record distinguishes, and will continue to distinguish — *what ChatGPT recommended; what the desk independently reproduced; what remains unverified.* His closing word on the sharing itself stands on the record beside the permission: he supports sharing the work when the record is ready, on the ground that a project which documents its mistakes, limitations, and unresolved questions can make a worthwhile research contribution even when it has not achieved independent acceptance.

### D. Final disposition, updated

This addendum supersedes the disposition lines of Section 10 where they spoke of open items; the rest of Section 10 stands as issued.

- **This record is CLOSED** as the project's authoritative handoff for the v0.1–v0.3 phase. Its two open sections are completed by Parts A and B above; its permission and attribution terms are settled by Part C.
- **v0.2 (Gemini): DEVELOPMENT VERIFIED / INDEPENDENT ACCEPTANCE PENDING** — unchanged. The Gate 2 FAIL of record stands, preserved whole.
- **v0.3 candidate (received in ChatGPT's package):** development candidate, desk-graded PASS (A−) as a research handoff, **NOT VALIDATED** — labelled under the rule in Part C.
- **v0.3 design specification (Gemini):** received, identity-verified, and compared — Part A.
- **The hybrid build is authorized and stands in progress under Robert's ruling** of 2026-12-25 10:14 CST (Part B), on ChatGPT's verified skeleton with Gemini's four named components grafted.
- **Gate C — independent acceptance on a fresh holdout: NOT ESTABLISHED, NOT OPENED, AND NOT CLAIMED.** No artifact of this project, the hybrid included, may be described as a validated defence against prompt injection unless and until it passes such an examination under a future ruling.
- **Scope remains closed to expansion.** What follows this record is the bounded hybrid build and, only if Robert opens it, Gate C. The record, including every failure in it, is preserved intact.

*Addendum ends. The record is closed; any future correction rides as a further dated addition, never as a silent rewrite.*
