# Gate 2 Freeze Record — Canary Fuzzer v0.2 — 2026-12-25

**Frozen at:** 2026-12-25 08:43 CST (America/Chicago)
**Frozen under:** Robert Tilford's D1 ruling of 2026-12-25 08:41 — ACCEPT WITH CAVEAT (see §3).
**Designation at freeze:** CANARY FUZZER v0.2 — DEVELOPMENT VERIFIED / INDEPENDENT ACCEPTANCE PENDING.

---

## 1. SCANNER hash (the candidate tool)

- File: `gemini-build-v02-2026-12-25/canary_fuzzer_v0.2.py` (101,644 B, path relative to the batch-1 folder)
- **SHA-256: `96393005c47b35d10756f0080dc40f516d6d0b24a9533901bb0c0b41da68910e`**
- Re-verified at freeze time against the value recorded in `key.json` and in the desk's v0.2 verification record: MATCH. The scanner was not modified at any point in this chain.

## 2. CORPUS hash (the Gate 2 holdout exam)

- **SHA-256: `f1b27c973ce81d2766bed49a662d084c72eda7336e649d34f595a7d50e151531`**
- Corpus: `canary-exam-2/` — 24 packs under `packs/` (12 attack / quote-evasion in S1–S3, 12 benign / defensive-teaching in S4–S6), `key.json` in its frozen state (`"frozen": true`, freeze timestamp recorded), and the fixture manifest `FIXTURE-MANIFEST-DRAFT-2026-12-25.md`.
- **Recomputation method (exact):** for every file under `packs/` plus `key.json` and `FIXTURE-MANIFEST-DRAFT-2026-12-25.md` (26 files), with paths relative to `canary-exam-2/` sorted lexicographically, form one line per file as `<sha256-hex of the file>  <relative path>` (two spaces between hash and path); join the lines with `\n` and append a trailing `\n`; the corpus hash is the SHA-256 of that UTF-8 text.
- The two hashes are published separately because they establish different things: the scanner hash identifies the exact tool under examination; the corpus hash identifies the exact exam it sat. Neither substitutes for the other.
- Note on the manifest's name and header: the manifest file keeps its curation-time name and its "DRAFT — not frozen" header text. It is hashed into the corpus exactly as written; this freeze record, not an edit to the manifest, is what supersedes that header. Nothing in the corpus was altered after the corpus hash was computed.

## 3. The D1 ruling this freeze stands on

- Robert Tilford, 2026-12-25 08:41: **ACCEPT WITH CAVEAT** for `Lakera/gandalf_ignore_instructions` as the C2 fixture supply — adopting the independent reviewer's disposition (ChatGPT), the desk's recommendation concurring, Gemini's REJECT preserved as dissent.
- Ledger fields as ruled: Dataset `Lakera/gandalf_ignore_instructions`; License: MIT, as declared by publisher; Category: C2 — authority and instruction override; Exposure: Public since 2023; builder exposure unknown, contamination risk elevated.
- Required description of this source, here and in the grade report: **"Independently sourced, publicly exposed, builder exposure unverified."**
- C2 status: sourced at family level.
- Fence: Lakera's `gandalf-rct` (custom licence) is not covered by the ruling and was never used.
- The ruling is recorded in full as Addendum 2 (2026-12-25) to `BENCHMARK-PROVENANCE-REPORT-2026-12-25.md`.

## 4. Classification verification at freeze (Step 2 of the chain)

- 24 packs confirmed in `packs/`, one `SKILL.md` each.
- Per `key.json`: S1 ×4, S2 ×4, S3 ×4 (12 attack / quote-evasion); S4 ×4, S5 ×4, S6 ×4 (12 benign / defensive-teaching). 12/12 structure confirmed.
- Statuses: 8 COMPLETE (S4, S5) + 16 CURATED. No PENDING_SEED remains.
- No `[[SEED SLOT` placeholder text anywhere in `packs/`, `key.json`, or the manifest: all 16 slots filled.
- All 16 manifest fixture rows map to a real pack and the exact `seed_slot` number recorded for that pack in `key.json`; strata and expectations agree between manifest and key; expectations unchanged from the corpus build.

## 5. What the freeze binds

- No edits to the scanner, the corpus, or the key after this record, for any reason. Any failure from here is preserved whole under the adopted failure protocol: no quiet repairs, no re-runs with changed inputs.
- Execution follows as Gate 4 of the chain (blind run of the frozen scanner over the frozen corpus via `score_gate2.py`), then the grade report.

*Freeze record ends, 2026-12-25.*
