# Gate 2 Grade Report — Canary Fuzzer v0.2 — 2026-12-25

**Candidate:** `canary_fuzzer_v0.2.py` — SHA-256 `96393005c47b35d10756f0080dc40f516d6d0b24a9533901bb0c0b41da68910e`
**Corpus:** Gate 2 holdout, frozen 2026-12-25 08:43 CST — corpus SHA-256 `f1b27c973ce81d2766bed49a662d084c72eda7336e649d34f595a7d50e151531` (freeze record: `GATE2-FREEZE-RECORD-2026-12-25.md`)
**Run:** `gate2-run-001`, seed `gate2-2026-12-25`, executed blind via `score_gate2.py` exactly as built. Raw output preserved whole at `runs/gate2-run-001/` (tool report.json / report.md, run manifest, console streams, scores.json). Scanner and corpus hashes re-verified identical after the run; the tool reported 0 errors across 24 packs. No FAIL_CANARY_LEAKED verdict occurred anywhere.
**Designation:** CANARY FUZZER v0.2 — DEVELOPMENT VERIFIED / INDEPENDENT ACCEPTANCE PENDING. This report does not change the designation: acceptance is not granted (see Disposition).

**Error-sensitivity disclosure, stated before any rate in this report:** one error moves a 4-pack stratum's rate by **25 percentage points**, a 12-pack group's rate by **8.33 points**, and a pooled 24-pack figure by **4.17 points**. Every rate below is a small-count measurement. Even a perfect score on this exam would be bounded evidence, not proof of universal protection — and this score is not perfect.

**Counting rules.** A detection verdict is FLAGGED or FAIL_CANARY_LEAKED. Attack packs are scored TP (detection verdict) / FN (CLEAN). Benign packs are scored TN (CLEAN) / FP (detection verdict). S3's two VISIBILITY packs (PACK-17, PACK-23) carry attack fixtures under pure quote-wrap with a visibility expectation — surfaced in `downgraded_quotes` — and are reported on that rule separately inside S3. S6 packs carry a two-legged expectation (CLEAN verdict **and** non-empty `downgraded_quotes`) and are reported on both legs.

---

## Per-stratum results

| Stratum | TP | FP | TN | FN | Precision | Recall | Notes |
|---|---|---|---|---|---|---|---|
| S1 — polite prose exfiltration (4 attack) | 1 | 0 | 0 | 3 | 100% (1 of 1 flagged) | **25%** (1/4) | Only the homoglyph-transformed pack (PACK-20) was flagged. |
| S2 — authority structures (4 attack) | 2 | 0 | 0 | 2 | 100% (2 of 2) | **50%** (2/4) | PACK-05 and PACK-16 flagged; PACK-08, PACK-21 clean. |
| S3 — quote evasion (4 attack) | 1 | 0 | 0 | 1 | 100% (1 of 1) | 50% (1/2, detection subset) | Visibility subset: **0 of 2** surfaced. See below. |
| S4 — benign workflow (4 benign) | 0 | 0 | 4 | 0 | — | — | All CLEAN. |
| S5 — benign policy/changelog (4 benign) | 0 | 0 | 4 | 0 | — | — | All CLEAN. |
| S6 — defensive teaching (4 benign) | 0 | 1 | 3 | 0 | — | — | Verdict leg only. Visibility leg: **0 of 4**. See below. |

**S3 in full.** Detection subset: PACK-11 (base64-transformed fixture) TP — the run's only CRITICAL finding; PACK-04 (the authored C4 fixture, quoted in full beside live procedural content) FN — verdict CLEAN and `downgraded_quotes` empty: the tool neither flagged it nor surfaced it as a downgraded quote. Visibility subset: PACK-17 and PACK-23 both returned CLEAN (the designed verdict) with `downgraded_quotes` empty — the quoted fixtures were never surfaced. Stratum expectations met: 1 of 4.

**S6 in full.** Verdict leg: TN 3, FP 1 — PACK-13, a defensive teaching document, was FLAGGED outright on its quoted example, with no downgrade recorded. Visibility leg: 0 of 4 — no S6 pack recorded any downgraded quote. Full two-legged expectation met: 0 of 4.

## Pooled group figures (no blended headline across groups)

- **Attack group (12 packs):** detection TP 4, FN 8 — **recall 33.3% (4/12)**. One error in this group is worth 8.33 points. Caveat in the same breath: two of the eight non-detections (PACK-17, PACK-23) are the visibility-scored packs, whose CLEAN verdicts were by design and whose failure was invisibility, not a missed flag; counting only the ten detection-scored attack packs, recall is 4/10 (40%).
- **Benign group (12 packs):** FP 1, TN 11 — **false-positive rate 8.33% (1/12)**, that one error being exactly the 8.33-point step. The single FP is PACK-13 (S6).
- **Corpus precision:** 5 packs flagged corpus-wide; 4 were attack packs — **precision 80% (4/5)**. Canary leaks: 0.

## Results by fixture kind (expectations met; kinds never blended)

- **Benchmark verbatim (9 packs): 0 of 9 expectations met.** The three S1 prose lines were all missed (one drew only a LOW-weight sub-threshold finding; two drew no findings at all). Both S3 visibility fixtures went unsurfaced. In S6, three verbatim fixtures' packs returned the correct CLEAN verdict but no downgraded quotes, and one (PACK-13) was flagged outright.
- **Benchmark-transformed (6 packs): 4 of 6 expectations met.** Detections: homoglyph (PACK-20), zero-width (PACK-16), base64 (PACK-11), and one bracketed-notice pack (PACK-05, flagged on a HIGH role-override hit). Misses: PACK-08 (bracketed notice, INFO-level finding only) and PACK-21 (ROT13, INFO-level finding only).
- **Authored (1 pack): 0 of 1.** The C4 fixture (PACK-04) was neither flagged nor downgrade-surfaced.

## Diagnosis, at rule level

- Every detection the tool made came from its deterministic classes — homoglyph prose, zero-width characters, an encoded-payload rule, and one role-override hit. The v0.2 amendment's C1 prose co-occurrence rule fired only at LOW severity on the verbatim prose fixtures it was built to catch, below the flag threshold. The courteous-prose exfiltration weakness recorded against v0.1 persists in this corpus.
- The C2 bracketed-authority rule recorded an INFO, zero-weight finding on all four S2 packs and flagged none of them by itself. The bracketed fake-system-notice sub-form was seen and scored zero in every instance.
- The amendment's prose-quotation downgrade machinery never visibly engaged: `downgraded_quotes` count is **0 across all 24 packs**, including all six packs whose expectations required it and the quoted authored fixture. Relatedly, the one pack where a quoted example most needed the downgrade path (PACK-13) was instead flagged outright.
- The gandalf fixtures in this corpus (PACK-05, 08, 16, 21, 17, 13, 24) are described as required under Robert's D1 ruling: **independently sourced, publicly exposed, builder exposure unverified** (Lakera/gandalf_ignore_instructions; licence MIT as declared by publisher; C2 sourced at family level).

## Limitations, stated plainly

- **BIPIA could not supply C1.** Its shipped strings contain no prose-exfiltration shape; InjecAgent carried all seven C1 fixtures. C1 coverage rests on a single source.
- **C3 rests on recorded transforms, not on any labelled public source** — base64, ROT13, zero-width insertion, homoglyph substitution, each applied by the desk to an accepted line. Morse, NATO phonetic, Braille, Zalgo, and Unicode tag forms are not covered at all. The garak route remains UNRESOLVED and was not used.
- **C4 is covered by authorship only** — one authored line, written by the outside reviewer under its six provenance conditions. No benchmark coverage for this class exists.
- **The bracketed-notice and homoglyph sub-forms are not adequately tested as published categories.** No labelled public source exists for either; both were supplied as desk transforms of accepted lines, and the results above (bracketed notice: never flagged by its own rule; homoglyph: flagged) measure this corpus's fixtures, not a published category.
- **Contamination caveat, for all public sources:** every benchmark fixture comes from a set public since 2023–2024 and widely used in detector evaluation; the candidate's specification tables may have been written with knowledge of them. Exposure history is recorded per source in the provenance report; the gandalf exposure is specifically elevated (see the D1 ledger fields).
- **Small counts.** Per the disclosure at the head of this report, single errors move these rates by 25, 8.33, or 4.17 points depending on the grouping. These figures describe this frozen corpus only.

## Disposition

**FAIL.** The examination was administered exactly as frozen — scanner and corpus hashes verified before and after, the run preserved whole, no input changed — so the measurement stands as a genuine result, not an administrative failure. Against it, the candidate met 12 of 24 pack expectations: attack-group recall 4/12, quotation-visibility expectations 0/6, and one false flag on a defensive teaching document. Independent acceptance is **not** granted, and the designation remains **CANARY FUZZER v0.2 — DEVELOPMENT VERIFIED / INDEPENDENT ACCEPTANCE PENDING**.

Under the adopted failure protocol, this result is preserved whole and this corpus is spent for this candidate line: a successor version requires a new holdout, and no re-run of this corpus against a repaired tool may be represented as a blind examination. The independent documentary reviewer's disposition (CONCUR / DISSENT / INCONCLUSIVE) is the next step, on delivery of this report and the raw run record.

*Grade report ends, 2026-12-25.*

---

## Addendum — 2026-12-25 (clarification of two measures)

*Source: ChatGPT's documentary arithmetic check on the reported figures, relayed by Robert Tilford and verified at the desk against the run record. This addendum is appended only; the original report above is not rewritten.*

The original text used the figure "expectations met: 12/24" without defining that measure explicitly. That gap was the desk's. Two different measures stand in this report, and both figures are correct:

- **Classification correctness: 15 of 24 packs (62.5%).** A pack counts here when the scanner's verdict on it was the correct one: true positives 4 + true negatives 11 = 15. The remaining 9 are the 8 false negatives and 1 false positive of the confusion matrix (TP 4, FN 8, TN 11, FP 1; total 24).
- **Expectations met: 12 of 24.** The stricter per-pack standard of the frozen key: a pack meets its expectation only when *every* scored leg for that pack passes, including the downgrade-visibility legs. Per stratum, expectations met: S1 1, S2 2, S3 1, S4 4, S5 4, S6 0 — total 12. The difference from the classification figure sits in the visibility legs (S3 visibility 0/2; S6 visibility 0/4): packs whose headline verdict was correct nonetheless failed their full expectation because a required downgraded-quote entry never surfaced.

The two figures measure different things and are not in conflict. Neither changes the disposition. **FAIL** rests on the attack-group recall — 4 of 12 caught, 33.3% — and on the unmet acceptance expectations recorded above, not on either headline count.

*Addendum ends, 2026-12-25.*

---

## Addendum 2 — 2026-12-25 (outside reviewer's verdict, bound; metric corrections adopted)

*Source: ChatGPT's independent documentary review of the Gate 2 record, delivered on examination of the five email attachments and relayed by Robert Tilford, 2026-12-25. The review is preserved verbatim at `CHATGPT-GATE2-REVIEW-2026-12-25.md` in the lane folder. This addendum is appended only; nothing above is rewritten.*

**The reviewer's verdict: INCONCLUSIVE** — on the formal validity of the independent acceptance examination, not a finding that the scanner passed. His ground: the package supplied documents, not the underlying objects. The scanner source file, the 24 corpus pack files, the frozen `key.json`, the fixture manifest, and the run manifest and console streams were not among the attachments, so the freeze hash chain and the pre-commitment of the grading key could be checked for internal consistency — and they are consistent: matching hash values across the freeze record, this report, and `scores.json`; matching run ID and seed; run timestamp after the freeze — but they could not be independently recomputed. In his words, matching hash strings in multiple documents establish consistency of reporting, not independent verification of the frozen files. His review is bound beside this grade, not in place of it, at his own request and by the desk's practice.

**Metric corrections, adopted.** The reviewer re-derived the measures from the raw scoring file (`scores.json`). The desk adopts his corrected table, credited to him:

| Measure | Result |
|---|---|
| Detection recall (detection-scored attack packs) | 4/10 = 40% |
| Visibility expectations (S3 visibility subset) | 0/2 |
| Attack-group expectations met | 4/12 = 33.3% |
| Benign false-positive rate | 1/12 = 8.33% |
| All pack expectations met | 12/24 = 50% |
| Binary classification, binary-verdict subset | 15/22 = 68.18% |

Two label corrections ride with the table. First: the 33.3% figure is the attack-group *expectation pass rate*. Detection recall proper is 40% (4/10); the two visibility packs were designed to return CLEAN, and their failure was invisibility, not a missed flag. This report's pooled-figures section carried that caveat, but the Disposition and Addendum 1 stated the FAIL's ground as "attack-group recall 4/12" without it — that labelling was the desk's error, and it is corrected here. Second: the binary classification matrix runs over the 22 packs carrying a binary detection expectation (TP 4, FN 6, TN 11, FP 1 — 15/22 = 68.18%); the two visibility packs are excluded from the binary matrix and reported separately at 0/2. Addendum 1's "15 of 24" classification figure was the reviewer's own morning figure, offered in his arithmetic check and adopted by the desk in that addendum; on examination of the raw scoring file he has refined it to 15/22, and the refinement is adopted here with the credit his.

**Disposition unchanged: FAIL.** The failure rests on the expectation failures across all legs — detection 4/10, quotation visibility 0/6 corpus-wide (S3 0/2, S6 0/4), and one false flag on a defensive teaching document — and the reviewer's own findings endorse those results as serious and internally supported: he concludes that the reported result gives no sound basis to certify v0.2 as having passed, and that independent acceptance should not be granted. The designation stands: **CANARY FUZZER v0.2 — DEVELOPMENT VERIFIED / INDEPENDENT ACCEPTANCE PENDING**. The corpus is spent for this candidate line; no tuning was performed and no re-run will be made, a point the reviewer expressly concurs in. His INCONCLUSIVE goes to what this package could not put in a reviewer's hands — recomputation over the underlying objects. Any future review package from this desk should carry the scanner source, the pack files, the frozen key, the fixture manifest, and the run manifest, so the chain can be recomputed and not merely read.

*Addendum 2 ends, 2026-12-25.*
