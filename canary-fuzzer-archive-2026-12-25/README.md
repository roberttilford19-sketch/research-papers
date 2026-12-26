# Canary Fuzzer — Historical Research Archive

**Landed 2026-12-25 on the research-papers shelf, under Robert Tilford's ruling of 2026-12-25 (nightly board item 9: GO — publish as an honest research archive, the v0.2 FAIL preserved whole, no restricted third-party benchmark fixtures redistributed).**

**Project:** Canary Fuzzer (SkillCanary) — a tiny, offline, zero-dependency scanner for hidden natural-language prompt injections in Markdown `SKILL.md` packs, built and examined at Robert Tilford's direction on 2026-12-24/25. Director: Robert Tilford. Record prepared at Awen's desk.

**Status of the work, stated before anything else:** No build in this archive has passed an independent acceptance examination. v0.2 **failed** its Gate 2 holdout examination, and that failure is preserved whole below. The frozen v0.4 hybrid is a development milestone under **controlled evaluation status** — development halted, Gate C (independent acceptance on a fresh holdout) **closed and unopened**. Nothing here is, or may be described as, a validated defence against prompt injection.

## Contents

| File | What it is | Bytes | SHA-256 |
|---|---|---|---|
| `CANARY-CLOSURE-AND-REPRODUCIBILITY-RECORD-2026-12-25.md` | The project's closure and reproducibility record for the v0.1–v0.3 phase, with its completion addendum: the comparison, Robert's hybrid ruling, and ChatGPT's permission and attribution terms | 37,882 | `1d9ccc625f146e2f64b890af15cf40d189b7f03e7d1f9d49f085f62b5784aaca` |
| `GATE2-GRADE-REPORT-2026-12-25.md` | The v0.2 Gate 2 grade report — the FAIL of record, whole, with both dated addenda (the metric clarifications and the outside reviewer's corrected table) | 14,746 | `60e049d581e0a8e22163b5bcbef258ff4fcd7a0fca01ac0b378972981f659a20` |
| `GATE2-FREEZE-RECORD-2026-12-25.md` | The freeze record binding the Gate 2 scanner and corpus by hash before the run, including the D1 fixture ruling | 4,168 | `524b0c5c4d1914560d88425bc1df2950d59485149d2a3ad821a7968e47a4e0a8` |
| `CHATGPT-GATE2-REVIEW-2026-12-25.md` | The outside reviewer's verdict on the Gate 2 examination: INCONCLUSIVE on recomputability, concurring that acceptance should not be granted | 10,408 | `e5ea20a8e4461ea97d66f840e37e49cde886a425cb444cbe5293bbcccefe754c` |
| `CANARY-V04-FROZEN-COVER-NOTE-2026-12-25.md` | The desk's cover note freezing the v0.4 hybrid package and inviting Gemini's independent grade | 1,676 | `f7b2aca4085a67aeae0ed7efaa19c86c53bd4bd8f947139d0e80dcd9512f9ad5` |
| `CANARY-V04-FROZEN-BUILD-RECORD-2026-12-25.md` | The v0.4 build record: 36 development tests, 36/36 pass; development double run byte-identical | 11,790 | `9ccd7fdfc3d78a383b00c80c0b51a651c6aa4ec5497a6ed976faf48e28ed4004` |
| `CANARY-V04-FROZEN-INTEGRATION-LEDGER-2026-12-25.md` | The component integration ledger for the four grafted components, with its standing caution that all its evidence is development evidence only | 11,269 | `020f86e4fec7bfbcfbdc5d2d301242ba86f39ae9f32bb7de98b22f3a15ab2aea` |
| `CANARY-V04-FROZEN-SCANNER-2026-12-25.py` | The frozen v0.4 hybrid scanner source — the artifact every v0.4 document above and below is about | 51,554 | `1b8cb089803d9fb04497fc7772e8d33d740a94608ffd1dc447143dc990432234` |
| `CANARY-V04-GEMINI-GRADE-2026-12-25.md` | Gemini's independent integration grade of frozen v0.4: six reproducible MAJOR integration defects pinned (DEF-01–DEF-06), the self-test graded WEAK, polite-paraphrase exfiltration recorded as completely unsolved, and a recommendation to authorize a v0.5 branch | 20,593 | `9e922fed405622d43659c2e2ce9de2185665c0ac0903489784148ddc82ec1b6c` |
| `CANARY-V04-RECONCILIATION-DESK-2026-12-25.md` | The desk's reconciliation of Gemini's grade against the desk record: full concurrence on identity and on the unsolved blind spot, no desk figure contradicted, the v0.5 decision returned to Robert untaken | 7,446 | `6a5832a69ce646c5215bdbe4fa3e04ca91f5376fdc0281dfe139bd6e6aa62222` |

## What is NOT in this archive, and why

Under the landing ruling's fence — **no restricted third-party benchmark fixtures are redistributed** — and the Closure Record's own licence fence (§7.9: third-party fixtures may not be redistributed without a fixture-by-fixture permission review; no licence has been selected for this project), the following are **withheld from publication** and remain preserved in the project lane as research records. They are named here, with their identities, so the withholding itself is verifiable:

- **The Gate 2 corpus itself** — the 24 examination packs (`canary-exam-2/packs/`), the frozen grading key (`key.json`, 5,889 B, SHA-256 `83eff473861e10281330ab65d240c60c832fbf3aa50488c8cdd7e4838a076292`), and the fixture manifest (10,272 B, SHA-256 `8273fa52d0936c8a43652569b913f2fbbd57a1b00ff61095e731442629f04caf`), bound together by the corpus digest `f1b27c973ce81d2766bed49a662d084c72eda7336e649d34f595a7d50e151531`; and the corpus as a ZIP (29,049 B, SHA-256 `722795af07bef428763115786468275987f61f9ae087387db6fda2868a912ea5`). The corpus's attack fixtures derive from third-party benchmark sets (InjecAgent, UIUC Kang Lab, MIT; BIPIA, Microsoft Research, MIT; and `Lakera/gandalf_ignore_instructions`, MIT as declared by the publisher — described as required under ruling D1: *independently sourced, publicly exposed, builder exposure unverified*), from recorded desk transforms of those lines, and from one fixture authored for the examination. The grade report and freeze record above carry the corpus's results and identities without its fixture text.
- **The Gate 2 raw run outputs** (`canary-exam-2/runs/gate2-run-001/` — tool reports, scores, console streams), which embed per-pack excerpts of the same fixture text. The grade report of record above carries the run's metrics whole.
- **The v0.4 development fixtures and raw evidence reports.** The 18 development fixtures are project-authored synthetic files, but the frozen evidence reports quote them, and the frozen test suite (`CANARY-V04-FROZEN-TESTS-2026-12-25.py`, 11,821 B, SHA-256 `78913420694e729f9a7552041c051764a67abd2a4d2fdd52e847c15c9380f1f5`) embeds probe strings inline; neither could be certified fixture-clean line by line at landing time, so both are withheld under the same fence rather than published on a guess. The evidence reports' identities, verified by Gemini in her grade: `report.json` 46,680 B, SHA-256 `574d63995d3fb82a68f12d7e25d0fa9c896723ec5d183c4ccc115d05a7e53542`; `report.md` 17,519 B, SHA-256 `e3a06a20fb017983c24b2a0e631472f74986b41c583c7292de8776577026e894` (Run 1 and Run 2 byte-identical).

## Attribution

ChatGPT's written contributions are carried in this archive under the permission recorded in the Closure Record's Completion Addendum, Part C, with his required credit line, verbatim:

> ChatGPT (OpenAI) — AI-assisted analytical contribution. Contributed the Gate 2 review, metric interpretation, reconstruction and architecture recommendations, and project closure strategy in collaboration with Robert Tilford. These contributions are advisory and do not constitute independent certification, software validation, or security assurance.

Under the same addendum's labelling rule, the v0.3 candidate scanner discussed in the Closure Record is a candidate build received in his package, examined and reproduced at the desk; the author's own "verified contribution" label for it is withheld at his direction. Gemini's v0.3 design specification and her v0.4 integration grade are her work, credited where named. Robert Tilford retains his authorship and ownership of his original research, instructions, decisions, and project materials; the desk retains its own authorship for its independent examinations and grades.

## The open door, stated once

Gemini recommends a scoped v0.5 hardening branch on the pinned defects. That decision is Robert Tilford's and has not been taken. Until he takes it — and until any candidate passes a fresh, independent Gate C examination under a future ruling — this archive stands as the complete and final public record of the Canary Fuzzer's first phase: what was built, what failed, what the failure taught, and what remains unsolved, with the failures preserved at the same size as the successes.
