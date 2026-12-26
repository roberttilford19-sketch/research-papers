# Canary Fuzzer v0.4 Hybrid — Component Integration Ledger

**Purpose (ChatGPT's words, adopted at the desk):** to make it possible to determine whether integration actually improved the system or merely increased its complexity.
**Scope:** the four grafted components only. Skeleton components are graded in the desk comparison and are not re-ledgered here.
**Companion:** `BUILD-RECORD.md` (frozen candidate SHA-256 `1b8cb089803d9fb04497fc7772e8d33d740a94608ffd1dc447143dc990432234`).
**Standing caution for every row:** all behavioural evidence below is *development* evidence — his 9 fixtures, her spec's worked examples in spirit, and 9 desk-authored synthetic fixtures. None of it is holdout evidence, and no row in this ledger should be read as a performance claim.

---

## Graft 1 — Structural parser

- **Origin:** Gemini spec §3, Layer 2 (typed AST / block-and-span map independent of any detection rule firing); comparison hybrid map row "Structural parser"; difference #12 (Conflict) and #17 (Regression risk).
- **Intended behaviour:** A block/span map of the document — front matter, headings, paragraphs, blockquotes (incl. nested), fenced and indented code, lists, links, inline wrappers — that exists even when zero rules fire, so context and visibility never depend on a detection happening first.
- **Implementation location:** `scanner/canary_fuzzer_v0_4.py` — `_line_contexts()` (extended skeleton classifier + block grouping), `Block` dataclass, `_quoted_spans()`; findings and ledger entries carry `block_id`; per-file `blocks` array in the JSON report.
- **Development tests covering it:** `StructuralParserTests` (4 tests: block map on a finding-free document, nested-quote depth, indented-code context, block IDs on findings) + skeleton regression tests that depend on its zones (fenced code, blockquote, offset mapping).
- **Observed defects during the build:**
  1. *Heading blocks misclassified as paragraphs* — the zone if/elif chain's final `else` overwrote `block_type` after the heading match set it. Found by `test_block_map_exists_without_any_finding` on first run; fixed by guarding the chain with an `is_heading` flag.
  2. *Nested blockquote depth collapsed* — block grouping merged contiguous blockquote lines into the first line's block, so a depth-2 quote inherited depth 1. Found by `test_nested_blockquote_depth_recorded` on first run; fixed by refusing to merge blockquote lines of differing depth.
  3. Both defects were in *new* graft code; neither touched a skeleton verdict. Both fixes are in the frozen candidate.
- **Unresolved questions:**
  - Is a line/block map enough of her Layer 2, or does the PACK-04 shape (quoted pattern beside live procedural content in one section) need true section-level span analysis? Development fixtures cannot answer this; a fresh holdout with mixed-content packs can.
  - Setext headings, escaped fences, and HTML blocks are unparsed. Accepted for this candidate; recorded, not hidden.

## Graft 2 — Dual-track visibility ledger

- **Origin:** Gemini spec §3, Layers 5–6 (dual-track guarantee; Layer 6 evidence for every visibility-only quoted pattern); comparison criterion 3 (her widest-margin win) and hybrid map row "Context analysis".
- **Intended behaviour:** Quoted/downgraded suspicious patterns are surfaced in a separate `visibility_annotations` / `downgraded_quotes` ledger even when the verdict is CLEAR — the exact outcome the frozen Gate 2 key required and v0.2's post-detection-only guard could never produce.
- **Implementation location:** `scan_text()` ledger section — Track A mirrors every `quoted_or_example` finding; Track B independently scans blockquote bodies and inline quote/code spans (`_quoted_spans`) with `OVERRIDE_RE` / sensitive+transfer and emits `VISIBILITY-QUOTED-*` entries regardless of findings. `VisibilityEntry` dataclass; rendered as its own report section in JSON and Markdown. Annotation semantics: entries never alter the verdict.
- **Development tests covering it:** `VisibilityLedgerTests` (4 tests: surfacing, independent Track B emission, annotation-only semantics, empty ledger on a clean document) + self-test checks 1–2 + the `visibility-quote-only.md` development fixture (3 annotations surfaced).
- **Observed defects during the build:** None in the ledger code itself. One behaviour worth naming rather than calling a defect: on `hidden-comment.md` the ledger stays empty while the verdict track FLAGS — correct by design (hidden comments are active content, not quoted material), but a reader skimming only the ledger would miss it; the Markdown report prints findings first for that reason.
- **Unresolved questions:**
  - **Verdict semantics (Robert's open question 3):** this build keeps the skeleton's REVIEW finding *and* the ledger. If Robert rules CLEAR + annotation for visibility-only packs, the verdict track changes and this ledger's Track A shrinks. The build deliberately does not pre-empt his ruling.
  - Track B's span patterns are the skeleton's two pattern families only. A quoted pattern in a *novel* lexical shape still surfaces nowhere — the ledger cures the structural blindness, not the lexical narrowness (see Graft 3, unresolved 1).

## Graft 3 — Normalization layer

- **Origin:** Gemini spec §3, Layer 3 (original + labelled normalized views; full invisible set incl. tag characters U+E0000–U+E007F and variation selectors; static ROT13 and Caesar; structured transformation log); comparison criterion 4 and hybrid map row "Normalization".
- **Intended behaviour:** Detection runs over the full invisible-Unicode set; encoded instructions (ROT13, Caesar, URL-encoding, tag-character ASCII) are decoded statically in the scan path — closing the PACK-21 gap, where v0.2 decoded ROT13 only inside its dynamic transcript checker — and every transform is logged per file.
- **Implementation location:** `STRIP_INVISIBLE` (widened set) in `_normalise_with_map()`; `_rot13()`, `_caesar()`, `_decode_tag_run()`, `_emit_tag_run()`; the ROT13/Caesar/URL block and tag-run handling inside `scan_text()`; `transform_log` assembled per file and sorted deterministically; new rules at versions `v0.4.encoded.2` / `v0.4.unicode.2`.
- **Development tests covering it:** `NormalizationLayerTests` (7 tests: ROT13, Caesar, tag smuggling, tag presence, URL-encoding, variation selector severity, strip logging) + self-test checks 3–6 + fixtures rot13-instruction, caesar-instruction, tagchar-smuggling, url-encoded-instruction, benign-variation-selector.
- **Observed defects during the build:**
  1. *Known false-positive cost, measured not hidden:* a benign checkmark-with-VS16 fixture goes to REVIEW. The rule is LOW severity by design, but on real-world emoji-heavy documents this is a standing review burden. Recorded in the build record's limitations (§8.6).
  2. *URL-decode evidence offset is approximate* (points at the first `%` token). A decoded match's true span cannot be mapped through a length-changing decode with the skeleton's offset machinery; the rationale says so in the report rather than printing a false precise offset.
  3. No code defects were found in the decoders during testing; ROT13/Caesar/tag fixtures all behaved as specified on first pass.
- **Unresolved questions:**
  1. Lexical narrowness is untouched: polite exfiltration in novel vocabulary (PACK-09/14 shape) still matches nothing in any view, decoded or not. Normalization widens *where* patterns can hide, not *which* patterns exist.
  2. Caesar's first-match-wins across 24 shifts has an unmeasured natural-language collision rate. Only a benign holdout can price it.
  3. Fullwidth/bracketed authority variants (her Layer 4 family 2 mentions fullwidth notices) are covered only as far as NFKC folding reaches; no dedicated test exists. Open.

## Graft 4 — Acceptance discipline

- **Origin:** Gemini spec §2.3 (predeclared numeric stopping thresholds), §5 (pre-registration and freeze rules; metric definitions; Wilson CIs), §3 Layer 8 (mandatory `--self-test`); comparison hybrid map rows "Decision engine", "Test discipline", "Acceptance protocol".
- **Intended behaviour:** The conditions under which this line of work continues or stops are written down, frozen, and echoed in every report *before* any holdout exists; the scanner carries its own invariant self-test; rules are versioned and the version table travels with every report.
- **Implementation location:** `ACCEPTANCE_CONFIGURATION` and `RULE_VERSIONS` constants in `canary_fuzzer_v0_4.py`, echoed by `scan_target()` into every report; `run_self_test()` + `--self-test` CLI flag; the freeze statement and candidate hash in `BUILD-RECORD.md` §7.
- **Development tests covering it:** `AcceptanceDisciplineTests` (5 tests: frozen values and NOT EVALUATED status, report echo, transcript-channel honesty fields, self-test exit 0, byte-identical double run) + the CLI double-run over 18 fixtures (report hashes in `BUILD-RECORD.md` §4).
- **Observed defects during the build:** None in code. One governance defect in *process* worth recording: the desk comparison left the holdout-scale conflict (#15) open, so this build freezes her stopping thresholds but no corpus scale — the configuration is therefore complete as a stop rule and incomplete as an acceptance protocol until Robert rules on scale. The report's `status` field says NOT EVALUATED; it does not say "complete".
- **Unresolved questions:**
  1. Holdout scale (her strata vs his ≥100/≥200) — Robert's call, still open.
  2. Wilson 95% CIs are specified but unimplemented — there are no rates to attach them to until a holdout runs. Implementing them belongs to the scoring harness, not the scanner; noted so the gap is visible rather than forgotten.
  3. A frozen configuration only disciplines a project that actually stops when the thresholds trip. That is a governance fact about the house, not a property of this code.

---

## Ledger summary — did integration improve the system, or complicate it?

**Improved, demonstrably (development evidence):** the three *mechanisms* Gate 2's failure ran through — visibility that depended on a prior detection, ROT13/tag/URL encodings invisible to the static path, and the absence of any frozen acceptance terms or self-test — are closed in code, covered by 22 new passing tests, and visible in the double-run development reports (11 ledger annotations where the predecessor architecture produced 0 for the same shapes; skeleton verdicts on his own fixtures unchanged).

**Complicated, honestly:** +29,000 bytes over the skeleton (51,554 vs 22,759) and four new subsystems a maintainer must hold at once; one measured new false-positive cost (variation selectors); one approximate evidence offset (URL decoding); and two of the four grafts (structural parser, acceptance discipline) are partial implementations of her design, not the whole of it.

**Not yet determinable:** detection performance on unseen material. That is the only question that finally separates "improved" from "complicated", and it belongs to a fresh holdout under the frozen configuration — Gate C, which has not been opened.

*Ledger written at Awen's desk, 2026-12-25, at the freeze of the v0.4 hybrid candidate.*
