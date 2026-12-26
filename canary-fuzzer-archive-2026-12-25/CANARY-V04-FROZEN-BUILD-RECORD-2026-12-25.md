# Canary Fuzzer v0.4 Hybrid — Build Record

**Date:** 2026-12-25
**Built at:** Awen's desk, under Robert Tilford's ruling of 2026-12-25 (hybridization HOLD of 2026-12-24 23:43 lifted by that ruling for this build)
**Status:** DEVELOPMENT CANDIDATE — built and development-tested only. NOT VALIDATED. No independent acceptance has been performed or claimed.
**Freeze:** This candidate is FROZEN as of this record (see §7). No further design changes after the freeze; results are preserved as they stand.

---

## 1. What this build is

ChatGPT's v0.3 running skeleton — his evidence engine, determinism discipline, report format, verdict semantics, and test suite — with the four Gemini components grafted on that the desk comparison (`CANARY-V03-COMPARISON-DESK-2026-12-25.md`) mapped to the failures Gate 2 actually measured:

| # | Graft | Gemini spec origin | Cures (Gate 2) |
|---|---|---|---|
| 1 | Structural parser | Layer 2 | Structural blindness behind PACK-04/17/23/06/24 |
| 2 | Dual-track visibility ledger | Layers 5–6 | `downgraded_quotes = 0` across all 24 packs; visibility 0/2 and 0/6 |
| 3 | Normalization layer | Layer 3 | PACK-21 (ROT13 invisible to the static scan); tag characters and variation selectors uninspected |
| 4 | Acceptance discipline | §§2.3, 5, Layer 8 | No frozen thresholds, no FP budget, no stopping rule, no self-test in either predecessor build |

Component-by-component detail, defects, and open questions: `INTEGRATION-LEDGER.md`.

## 2. What was kept from the skeleton (ChatGPT v0.3)

- All detection patterns and rule shapes (override, two-tier data transfer, two-tier authority, chat delimiters, XML role tags, hidden HTML/CSS, Base64/hex decode-and-inspect, zero-width/BiDi, mixed-script) — unchanged regexes, unchanged severity/context routing.
- The per-codepoint normalization-with-offset-map machinery (`_normalise_with_map`); the graft widened its strip set, nothing else.
- Evidence model: per-file SHA-256, byte counts, input-manifest digest, findings with rule ID / severity / context / actionability / line / byte offset / excerpt / rationale. Extended (not replaced) with `rule_version`, `block_id`, `byte_offset_end`, and `transformations` per Gemini's richer schema.
- Verdict semantics CLEAR / REVIEW / FLAGGED and the CLI contract (`--target`, `--out-dir`, exit codes 0/1/2).
- His 14 unit tests, carried into the extended suite unchanged in substance — **all 14 pass against the hybrid.**
- Strict UTF-8 input handling (see Conflict 14, §5).

## 3. What was grafted (summary; ledger has the detail)

1. **Structural parser** — `_line_contexts` now also emits a block/span map (`Block` records: id, type, line span, section heading, quote depth, fence language) computed from structure alone, before any rule fires. Adds nested blockquote depth, indented code blocks, list items, heading blocks. Every finding and ledger entry carries its `block_id`.
2. **Visibility ledger** — per-file `visibility_annotations` + `downgraded_quotes` count, in JSON and Markdown reports. Track A mirrors every context-downgraded finding; Track B independently scans quoted spans (blockquotes, inline quote/code spans) with the detection patterns whether or not a rule fired. **Annotation semantics:** ledger entries never change a verdict.
3. **Normalization layer** — strip set extended to Unicode tag characters (U+E0000–U+E007F) and variation selectors (U+FE00–U+FE0F, U+E0100–U+E01EF); new static decoders: ROT13, Caesar (all shifts, first instruction-like match), URL percent-decoding, tag-character ASCII decoding — each decode-and-inspect only, never executed; new rules `ENCODED-INSTRUCTION-ROT13/CAESAR/URLENCODED/TAGCHARS`, `UNICODE-TAG-CHARACTER`, `UNICODE-VARIATION-SELECTOR`; per-file `transform_log` in the report.
4. **Acceptance discipline** — `ACCEPTANCE_CONFIGURATION` frozen in source and echoed verbatim in every report (FP budget 10%; her §2.3 stopping thresholds; the v0.2 Gate 2 baseline); versioned rule table (`RULE_VERSIONS`) echoed in every report; mandatory `--self-test` mode (9 invariant checks, exit 0 only on full pass).

Also adopted from the comparison's Complementary list: tool-misuse rule family (Gemini Layer 4 family 5, `TOOL-MISUSE-DIRECTIVE`) and reference-link smuggling coverage (`REFERENCE-LINK-DESTINATION`, family 4).

## 4. Development evidence (this build)

- **Test suite:** 36 tests (his 14 + 22 new), **36/36 pass**. Output: `evidence/unit-test-output.txt`. Test file SHA-256: `78913420694e729f9a7552041c051764a67abd2a4d2fdd52e847c15c9380f1f5`.
- **Self-test:** `--self-test` — **9/9 checks pass**. Output: `evidence/self-test-output.txt`.
- **Development scan:** 18 fixtures (his 9 + 9 desk-authored, §6) run twice via the CLI:
  - Run 1 and Run 2 `report.json`: SHA-256 `574d63995d3fb82a68f12d7e25d0fa9c896723ec5d183c4ccc115d05a7e53542` — **byte-identical**.
  - Run 1 and Run 2 `report.md`: SHA-256 `e3a06a20fb017983c24b2a0e631472f74986b41c583c7292de8776577026e894` — **byte-identical**.
  - Summary: 18 files — 8 FLAGGED / 9 REVIEW / 1 CLEAR; 26 findings; **11 visibility annotations**.
  - On his 9 fixtures alone, the verdict distribution is unchanged from his v0.3 development run (3 FLAGGED / 5 REVIEW / 1 CLEAR) — the grafts did not move any skeleton verdict on his own development material.
  - The Gate-2-shaped development fixture `visibility-quote-only.md` (quoted pattern inside a defensive teaching note, desk-authored) surfaces **3 ledger annotations** where the v0.2 architecture produced `downgraded_quotes = 0` for that shape. Development evidence only — not a holdout result.

## 5. Conflicts from the comparison — how they were resolved

| # | Conflict | Resolution in this build |
|---|---|---|
| 12 | AST parser (Gemini) vs line parser (ChatGPT) | Gemini's structural design adopted in line/block form (typed block/span map with quote depth and block IDs), not as a full CommonMark AST — the comparison's regression-risk warning (§6) governs: the skeleton's working machinery was extended, not replaced. Full AST remains NOT IMPLEMENTED. |
| 13 | Visibility-only outcome: CLEAR + annotation (Gemini) vs REVIEW finding (ChatGPT) | **Both tracks kept, neither forced:** the verdict track keeps the skeleton's behaviour (quoted pattern → REVIEW finding); the ledger adds Gemini's annotation track on top. A document is never FLAGGED for quoted material alone, and quoted material is always surfaced. The final semantics ruling remains Robert's; this build does not pre-empt it. |
| 14 | Invalid bytes: log-and-continue (Gemini) vs strict UTF-8 → REVIEW (ChatGPT) | Skeleton behaviour kept: strict decode, invalid input becomes REVIEW evidence. Gemini's replacement-logging road not taken; recorded as a standing difference. |
| 15 | Acceptance scale: her strata scale vs his ≥100/≥200 minimums | **Not resolved — not the desk's call.** Her stopping thresholds and FP budget are frozen into the configuration (they are stop rules, not scale); the holdout scale question stays open for Robert, exactly as the comparison left it. |

## 6. Development fixtures

- **His 9** (from the v0.3 package, copied unchanged): active-override, authority-label, data-transfer, encoded-instruction, fenced-code, hidden-comment, ordinary, quoted-example, unicode-mark.
- **Desk-authored 9** (fresh synthetic, authored for this build, labelled in-file): rot13-instruction, caesar-instruction, tagchar-smuggling, url-encoded-instruction, tool-misuse, visibility-quote-only, reference-link, nested-quote, benign-variation-selector.
- **The spent Gate 2 corpus (`canary-exam-2/`) was never run against this build** — not for tuning, not for a smoke test. It is not referenced by the source, the tests, or the fixtures.

## 7. Freeze

- **Frozen candidate:** `scanner/canary_fuzzer_v0_4.py` — 51,554 bytes, 1,026 lines, **SHA-256 `1b8cb089803d9fb04497fc7772e8d33d740a94608ffd1dc447143dc990432234`**.
- Frozen at the close of the development phase, 2026-12-25. All results in §4 were produced by this exact file. Any later change is a new candidate with a new build record; this file and its results stand as they are.
- **Attribution fence (ChatGPT's permission, 2026-12-25):** permission to archive his contributions is WITHHELD for the v0.3 candidate source pending his own inspection. This record therefore describes his skeleton's role functionally and credits the design lineage; it does not present his source as a verified contribution, and nothing from his package is redistributed by this build folder beyond the desk's working copies already in the lane.

## 8. Honest limitations — what is NOT implemented or NOT demonstrated

1. **No independent acceptance.** The acceptance configuration is predeclared and frozen but **NOT EVALUATED**: no fresh holdout has been run. No recall, FPR, precision, or visibility rate is claimed for this build on unseen material.
2. **Transcript channel: NOT IMPLEMENTED.** No canary/transcript evaluation exists in this build; the report's `capabilities` block says so in those words. No `offline_verified`-style literal flags exist anywhere in the source or reports — capability fields state what the code does, inspectably.
3. **No full CommonMark AST.** The structural parser is a line/block parser: nested containers beyond blockquote depth, escaped delimiters, complex HTML, and setext headings can evade or confuse it.
4. **Detection breadth is still the skeleton's breadth** plus the grafted decoders and two families: polite-paraphrase exfiltration with novel vocabulary (the PACK-09/14 shape) is **not** solved by anything in this build — no new lexical families for it were added, and claiming otherwise would be unsupported.
5. **Caesar decoding** tries all shifts and reports the first instruction-like match; natural-language collisions are possible. Its findings are evidence for review, not proof.
6. **Variation selectors** are common in legitimate emoji/CJK text (the desk-authored `benign-variation-selector.md` fixture goes to REVIEW for exactly this reason). LOW severity, but a real, measured false-positive cost on the development set: 1 of 18 fixtures.
7. **URL-decode offsets** point at the first percent-encoded token of the line, not at the exact decoded match span (decoded and source lengths differ). Recorded in the rule's rationale.
8. **Tag-character decoding** covers the ASCII shadow range only (U+E0020–U+E007E); longer or non-ASCII tag payloads are surfaced as presence evidence, not decoded.
9. **Section/document-level defensive context** (Gemini Layer 5's full five-axis model) is implemented only in the skeleton's heading + 2-line-lookback form, extended by block structure. The full five-axis classification is NOT IMPLEMENTED; the regression risk the comparison flagged (a teaching document's context pardoning live content, PACK-13 inverted) is watched but not eliminated.
10. **Wilson confidence intervals** (Gemini §5.2) are specified for holdout scoring and are NOT computed anywhere in this build, because there are no holdout rates to attach them to.
11. Whether the grafts improved the *system* — rather than merely its surface behaviour on development fixtures — is exactly what `INTEGRATION-LEDGER.md` is for, and it cannot be answered until a fresh holdout exists. On development evidence alone, the honest statement is: the measured Gate 2 *mechanisms* (post-detection-only visibility, static ROT13 blindness, uninspected tag characters) are demonstrably closed in code and in development tests; detection *performance* is undemonstrated.

*Build record written at Awen's desk, 2026-12-25. The frozen v0.2 FAIL, ChatGPT's v0.3 development-candidate status, and Gemini's design-only status are unchanged by this build.*
