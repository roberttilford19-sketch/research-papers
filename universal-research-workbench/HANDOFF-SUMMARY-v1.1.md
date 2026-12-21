# Universal Research Workbench v1.1 — Handoff Summary

**Purpose:** Transfer package for Awen Desk Share / Gemini and raw Gmail attachments.

**Packaging boundary:** The two HTML artifacts are copied byte-for-byte from the previously frozen/built files. No source edits, schema changes, new features, or repackaging transformations were applied to either HTML file. This Markdown file is a separate handoff document. Attach the two `.html` files and this `.md` file as files; do not paste HTML source into an email body.

## 1. Artifact identity and integrity

| Artifact | Exact bytes | SHA-256 (64 hex characters) | Status |
|---|---:|---|---|
| `Universal_Research_Workbench_v1.0.html` | 45,763 | `0b2d36fe603c6a74e68de37c9b98c184a69fd012c8054e37aeb6a6ee233cad49` | Frozen baseline; byte-for-byte copy of frozen v1.0 |
| `Universal_Research_Workbench_v1.1.html` | 55,844 | `23d6bf55e045288554b3a984a1c8b179a5d97ce76ba036de1139653e5fd469fd` | Conditional acceptance; independent re-grading required |

Checksums and byte counts were recomputed from the packaged files in the current working environment. The v1.0 source remains unchanged. Schema version remains **1** in v1.1.

## 2. Correction ledger — items 001–008

Status vocabulary is explicit: **PASS** means the described code correction is present and the stated code-level evidence supports it; **PENDING** means required execution evidence is not yet available; **DEFERRED** means the requested scope is not fully implemented and is intentionally not claimed as complete.

| Item | Correction / acceptance criterion | Status | Evidence and boundary |
|---|---|---|---|
| 001 | Reject incoming records that declare an unsupported future `schemaVersion`; do not reconstruct/launder them as schema v1. | **PASS** | `makeRecord()` checks an incoming `schemaVersion` before rebuilding the record (v1.1 line 95). Fixture A passed in the code-level harness. Schema-less CSV rows continue through the legacy v1 import path. |
| 002 | Bind each dataset's declared `recordIds` exactly to the actual records assigned to it; reject missing, duplicate, extra, or cross-dataset records. | **PASS** | `bindDataset()` and `validateDatasetBinding()` enforce unique IDs, dataset ownership, exact sorted membership, and digest consistency (v1.1 lines 90–91). Fixture G passed. |
| 003 | Replace weak digest/rollback fixtures with recomputed record-set tampering and a genuine IndexedDB transaction-abort rollback test. | **PENDING** | Fixture B performs a recomputed digest/tamper check and passed the code-level harness. Fixture E is implemented as a real two-object-store IndexedDB abort/rollback test, but has **not** been executed in a real browser in the available test record. Do not mark the complete item passed until E passes in-browser. |
| 004 | Detect duplicates globally across datasets, using the existing duplicate criteria and explicit human resolution. | **PASS** | `findGlobalDuplicate()` and import/save paths check stored records across datasets (v1.1 lines 94–95, 97, 134). Fixture F passed in the code-level harness. This is a duplicate lead, not an assertion that two records describe the same event. |
| 005 | Make dataset deletion atomic across the dataset, its records, linked duplicate-queue entries, and audit event. | **PENDING** | `deleteDataset()` submits all related operations through one multi-store readwrite transaction (v1.1 lines 80–81, 135–136). The implementation is present, but an injected transaction-failure test of this specific delete operation has not been run. |
| 006 | Enforce record validation inside `saveRecord()` itself, not only in UI callers. | **PASS** | `saveRecord()` begins with `validateRecord(r)`, verifies the target dataset, checks global duplicate collisions, rebinds and validates the dataset, then writes (v1.1 line 134). Fixture H exercised the record validator at code level; it did not execute the complete browser save UI path. |
| 007 | Harden backup restore and record/dataset relationship validation; strengthen audit protection. | **DEFERRED** | Restore now validates store shapes, versions, cases, records, duplicate IDs, dataset IDs, record-to-dataset references, dataset membership/digests, and duplicate-queue references (v1.1 line 151). However, audit history remains application-level append-only, not cryptographically tamper-evident. Full audit hardening is not complete; no cryptographic audit guarantee is claimed. |
| 008 | Expand chronological, geographic, and cross-dataset analysis; label outputs and report coverage separately from density/counts. | **DEFERRED** | Date/location coverage denominators, computational labels, exact-title cross-dataset comparison, and coverage-gap counts are present (v1.1 lines 122–127). Full geocoding/mapping, spatial clustering, advanced anomaly clustering, and broad temporal/cross-dataset correlation are not implemented. The delivered analysis is partial and must not be represented as complete scientific analytics. |

## 3. Compact line-numbered v1.0 → v1.1 change map

Line numbers refer to the packaged HTML files. This is a focused summary of the 001–008 corrections, not a claim that every line-level change is listed.

- **001 — future-schema import guard:** v1.0 line 93 (`makeRecord`) rebuilt incoming records without first checking a supplied version; v1.1 line 95 rejects non-object rows and calls `checkVersion(raw, 'Incoming record')` before reconstruction.
- **002 — exact dataset membership:** v1.0 lines 89–90 computed a digest and trusted `recordIds`; v1.1 lines 90–91 enforce unique IDs, dataset ownership, exact membership equality, digest equality, and analysis binding.
- **003 — stronger fixtures:** v1.0 line 150 had a malformed-digest check and an in-memory staged-object rollback simulation; v1.1 lines 153–159 replace these with recomputed record-set tampering (B) and a real IndexedDB transaction abort/rollback fixture (E). E is implemented but still awaits browser execution.
- **004 — global duplicate detection:** v1.0 line 96 compared imports against the current dataset's records plus the current batch; v1.1 lines 94–95 add `findGlobalDuplicate()`, and line 97 uses it during ingest. `saveRecord()` also checks globally at line 134.
- **005 — atomic deletion:** v1.0 line 80's `atomicWrite()` supported only put operations and had no dataset-delete routine; v1.1 lines 80–81 support delete/clear operations, and lines 135–136 add `deleteDataset()` to transact dataset, record, duplicate-queue, and audit changes together.
- **006 — write-path validation:** v1.0 line 132's `saveRecord()` did not call `validateRecord()` itself; v1.1 line 134 validates the record before persistence and checks the dataset and duplicate constraints.
- **007 — restore relationship checks:** v1.0 line 150's restore path lacked the complete duplicate-ID, dataset-ID, record-reference, exact membership, and duplicate-queue reference checks; v1.1 line 151 adds those checks before committing the restore transaction. Cryptographic audit protection remains deferred.
- **008 — analysis/coverage reporting:** v1.0 lines 121–125 showed raw chronological/location/cross-dataset counts and had a duplicate-queue display bug; v1.1 lines 122–127 add date/location denominators, explicit computational labels, coverage-gap denominators, and record-count context for exact-title comparisons. Full geospatial and advanced correlation work remains deferred.

Other visible v1.1 additions include the in-app builder note and the expanded fixture panel. They do not change the schema version.

## 4. Code-level fixture record: 7/7

The recorded Node/VM code-level harness result was **7/7 passed outside a browser**. The seven checks and their recorded outcomes were:

```text
PASS — A · Future schema rejection
PASS — B · Recomputed digest tamper rejection
PASS — C · Canonical serialization / SHA-256 equality
PASS — D · Malformed JSON rejection
PASS — F · Cross-dataset duplicate lookup
PASS — G · Dataset recordIds mismatch rejection
PASS — H · Record validation rejects future schema
RESULT — 7/7 code-level checks passed
```

**Important record-keeping qualification:** The retained test record contains the aggregate 7/7 result and these seven check identities. The earlier harness's verbatim raw stdout, including any per-test timing or formatting, was not retained in the handoff materials; the block above is the exact concise result record available, not a fabricated transcript. Fixture E was not part of that seven-check Node/VM run. A separate headless-browser attempt was blocked by the execution environment and is not a test pass.

## 5. Fixture E — real-browser execution procedure

Fixture E is present in the v1.1 app. It must be run in a browser with IndexedDB enabled; it was not executed in the earlier Node/VM harness.

1. Save `Universal_Research_Workbench_v1.1.html` to the device or computer on which the browser test will be run. Verify its byte count and SHA-256 against Section 1 before testing.
2. Open the local HTML file in a current browser that supports IndexedDB and Web Crypto (for example, a current Chrome, Edge, or Firefox build). Do not use a text previewer or HTML source viewer.
3. Wait for the workbench to initialize. Confirm that the database status indicates IndexedDB is ready. If initialization fails or IndexedDB is unavailable, record the environment and stop; do not count the fixture as passed.
4. Open the **Red-team fixture suite** section in the workbench.
5. Select **Run all integrity fixtures**.
6. Inspect the on-screen result list. Fixtures A, B, C, D, E, F, G, and H should each display **PASS**, and the summary should read **8/8 fixtures passed**.
7. Specifically verify the Fixture E label: **“Real IndexedDB transaction abort rolls back multi-store delete.”** The test creates an isolated temporary IndexedDB database with `left` and `right` object stores, seeds a `keep` record in each, starts a readwrite transaction, clears both stores, inserts a partial record, explicitly aborts the transaction, then reads both stores and verifies that the original `keep` records remain and no partial deletion escaped rollback. The temporary database is then closed and deleted.
8. Capture the complete results panel (or transcribe all eight PASS lines, browser name/version, operating system, date/time, and the final 8/8 count) for Awen's independent record. If any fixture fails, preserve the exact error text and do not report 8/8.
9. Treat a passing Fixture E as evidence of rollback behavior for this scoped transaction in that browser session only. It is **not** proof of power-loss durability, crash consistency, or behavior on every browser/device.

## 6. Remaining limitations — explicit

- No cryptographic protection against a person with direct browser-profile, Developer Tools, or filesystem access.
- Audit history is application-level append-only only; it is not cryptographically tamper-evident.
- No proof of power-loss durability or universal browser/device behavior.
- Restore relies on browser IndexedDB transaction guarantees; a complete cross-browser restore red-team campaign has not been run.
- Original source-file bytes are not embedded. `originalFileDigest` cannot independently re-authenticate the original source file during restore.
- Canonical JSON retains the legacy v1 behavior that maps `undefined` array elements to `null`; a cross-language specification ruling is needed before changing it.
- Full geographic mapping/geocoding and spatial clustering are not implemented.
- Advanced anomaly clustering and broad temporal/cross-dataset correlation are not implemented; cross-dataset comparison is limited to exact normalized-title matches.
- Chronological and geographic views are metadata counts with coverage denominators, not scientific findings or density estimates.
- Fixture E and a failure-injected rollback test of the actual `deleteDataset()` path remain pending real-browser execution.
- The entire UI has not received a complete real-browser acceptance test in the available test record.
- The workbench checks data structure, stored-record consistency, and provenance bindings. It does not establish the truth, accuracy, authenticity, or scientific validity of recorded claims.

## 7. Lane 2 proposals — all six remain unimplemented

1. Merkle manifests — **NOT IMPLEMENTED**
2. Witness signatures — **NOT IMPLEMENTED**
3. Reproducible query manifests — **NOT IMPLEMENTED**
4. Temporal provenance graph — **NOT IMPLEMENTED**
5. Blind duplicate review — **NOT IMPLEMENTED**
6. External integrity witnesses — **NOT IMPLEMENTED**

These remain proposals only. No Lane 2 feature was added in v1.1.

## 8. Handoff disposition

**v1.1: CONDITIONAL ACCEPTANCE FOR INDEPENDENT RE-GRADING — NOT CERTIFIED.**

Awen/Gemini should independently verify the two packaged HTML hashes and byte counts, run the full eight-fixture suite in a real browser (especially Fixture E), test actual dataset deletion under an injected transaction failure, recheck the original v1.0 defects, and confirm that v1.0 remains unchanged. Do not issue an integrity certificate or infer scientific validity from these checks.
