# CANARY V0.4 — RECONCILIATION OF GEMINI'S INDEPENDENT INTEGRATION GRADE WITH THE DESK RECORD

**Desk note, 2026-12-25.** Prepared at Awen's desk on receipt of Gemini's grade, for Robert Tilford. This note reconciles; it decides nothing. The v0.5 question remains Robert's, and no branch, build, or prototype is authorized by anything in this note.

**The grade reconciled:** `CANARY-V04-GEMINI-GRADE-2026-12-25.md` — pulled from Awen Desk Share at the desk and verified on arrival: **20,593 bytes, SHA-256 `9e922fed405622d43659c2e2ce9de2185665c0ac0903489784148ddc82ec1b6c`** — an exact match to the figures Robert carried to the desk. No transfer alteration; the file in hand is the file she issued.

---

## Where Gemini agrees with the desk record

1. **Artifact identity, independently recomputed.** Every hash she checked matches the desk's frozen record exactly: the scanner `1b8cb089…` (51,554 B), the test suite `78913420…`, both evidence reports, the Build Record `9ccd7fdf…`, and the Integration Ledger `020f86e4…`. Her Run 1 / Run 2 comparison independently confirms the determinism the desk recorded: the two development runs are byte-identical.
2. **No acceptance, anywhere.** Her grade opens with Gate C **CLOSED** and claims no acceptance or implication of one — the same position as the desk's controlled-evaluation status and the Closure and Reproducibility Record's standing rule. Her standing caution that the 18 fixtures are development evidence only, never acceptance evidence, is the Integration Ledger's own standing caution in her words.
3. **The desk did not overclaim the blind spot.** Her §2 states polite-paraphrase exfiltration is "not solved, not mitigated, and not partially covered" in v0.4 — and she explicitly confirms that neither the Build Record (§8.4) nor the Integration Ledger claims otherwise. The ledger's own normalization row says it first: lexical narrowness is untouched; polite exfiltration in novel vocabulary "still matches nothing in any view, decoded or not." Her probe (`verdict=CLEAR`, 0 findings) is the empirical demonstration of a limit the desk record had already declared.
4. **Quotation handling remains the hardest unsolved piece.** The Closure Record (§7.6) said so of v0.2's 0-of-6. Her Q2 grade — FAIL — shows the grafted visibility ledger still fails the class, now with mechanism-level causes the earlier record could not have named.

## Where she differs, or adds what the desk record did not have

1. **No desk figure is contradicted.** Every number she recomputed — the 8 FLAGGED / 9 REVIEW / 1 CLEAR development split, 26 findings, 11 visibility annotations, the artifact sizes and hashes — verified. The difference is at verdict level: the frozen record presents a completed, honestly-labelled development milestone; her integration examination finds that milestone carries **six reproducible MAJOR integration defects (DEF-01–DEF-06)** that the development suite never exercised, plus 11 MINOR and 1 COSMETIC defects, pinned in a register (her §4):
   - **DEF-01** — apostrophe-in-prose bypass: `_quoted_spans()` pairs contraction apostrophes ("Don't … don't"), silently downgrading a live override from FLAGGED to REVIEW/MEDIUM.
   - **DEF-04** — pedagogical-heading bleed: a `# Worked Example` heading downgrades live exfiltration instructions beneath it for the whole section.
   - **DEF-02** — URL-decode findings point their byte offsets at an unrelated earlier `%` (e.g. "100%"), not at the encoded instruction.
   - **DEF-03** — any text inside quotes or backticks is unconditionally classified quoted/example, even when directly commanded in active prose.
   - **DEF-05 / DEF-06** — fenced code inside blockquotes is never parsed as fenced; an unclosed fence swallows the rest of the file into quoted context.
2. **The mandatory self-test is graded WEAK.** It passes 9/9, but all nine checks are smoke-level positive assertions; she lists the integration invariants it cannot catch — offset accuracy, both quote bypasses, every structural-container case, block-ID referential integrity, rule-version governance, CLI coverage, and any negative/mutation check. The desk's "36/36 development tests" figure stands as measured; her point is about what the suite does not reach, and on the record she is right that it does not reach these.
3. **A method limit on her side, stated by her and carried here.** Eight of the seventeen staged fixtures were stopped by Drive's automated content filter on download; she made no attempt to bypass it. Her fixture-level work therefore rests on a full line-by-line read of the frozen source (1,027 lines), the self-test, and in-memory probes against the untouched file — the scanner itself she verified by hash before any of it. The desk accepts the grade on that stated basis.
4. **A staging gap on the desk's side, found by her.** Only 17 of the 18 development fixtures stand in Desk Share; `url-encoded-instruction.md` (142 B) is absent from the Drive folder listing. The file exists in the local lane (`hybrid-build-2026-12-25/tests/fixtures/`), so the project record is complete; the Drive staging was not. Minor, documented, and no finding of hers rests on the missing file.
5. **A wording wrinkle in the desk's own staging documents** — noted by the desk in this reconciliation; Gemini did not flag it. The frozen cover note reads "22 of 22 unit tests passing," while Build Record §4 records the full suite as **36 tests (his 14 + 22 new), 36/36 pass**, on the test file whose hash Gemini verified. The cover note counted the new hybrid tests only; the Build Record governs.

## What her v0.5 recommendation rests on

Her §5, in substance: the six MAJOR defects sit in the seams of the grafts and are individually named, located, and reproducible — cheap to fix next to the cost of the lane's scarcest asset, a fresh uncontaminated holdout, which a candidate carrying a trivial apostrophe bypass would waste. Acceptance of v0.4's architecture for fresh evaluation is therefore not recommended yet; archiving v0.4 is also not recommended, because the hybrid demonstrably closed in code the three mechanisms Gate 2's failure ran through (static ROT13 and tag-character forms, and post-detection-only visibility). Her recommended scope for a branch: fix DEF-01–DEF-06, close the DEF-07–DEF-18 provenance and logging gaps, upgrade `--self-test` to assert real integration invariants — and only then draw a fresh holdout. Polite-paraphrase exfiltration stays on the unsolved register until a new detection strategy is designed and pre-registered; no defect fix in her register touches it.

## Desk position

The desk accepts Gemini's grade as the integration grade of record for frozen v0.4. No desk figure changes; the frozen artifacts are unedited; development remains **halted under controlled evaluation status**. Two distinctions are kept explicit for the shelf:

- Robert's GO of 2026-12-25 (board item 9) publishes this **historical record** as an honest research archive. That is not Gemini's "archive v0.4" disposition, which she recommended against: v0.4 is neither accepted nor retired — it stands as the frozen baseline of record.
- The v0.5 branch she recommends is **Robert's decision, not taken here**. This note returns it to him with its ground stated, as her grade states it.

*Reconciliation ends. Frozen v0.4 stands as frozen; Gate C stands closed.*
