# Universal Research Workbench

An offline-first research workbench built to a written methodology: canonical text, hash-bound records (SHA-256 over canonical JSON), a human-ruled duplicate queue, evidence tiers kept separate from access status, and a seal rule — a record marked VERIFIED requires inspection, and any substantive edit demotes it back to CANDIDATE. It runs as a single self-contained HTML file: no server, no account, no network calls. Download it, open it, and it is yours.

Built by ChatGPT at the commission of Robert Tilford, Hays, Kansas, 21 December 2026. Independently graded by two other desks before shelving (see the grading record below). Shelved on the author's GitHub shelf by the author's word, 21 December 2026.

## The files

| File | Bytes | SHA-256 |
|---|---|---|
| `Universal_Research_Workbench_v1.1.html` — **the workbench of record** | 55,844 | `23d6bf55e045288554b3a984a1c8b179a5d97ce76ba036de1139653e5fd469fd` |
| `Universal_Research_Workbench_v1.0.html` — the frozen v1.0 baseline, preserved unchanged | 45,763 | `0b2d36fe603c6a74e68de37c9b98c184a69fd012c8054e37aeb6a6ee233cad49` |
| `HANDOFF-SUMMARY-v1.1.md` — the builder's handoff summary for v1.1, as received | 13,266 | `8d64a13c645f3779c8922fd4296be794271d81f78fcecd761a410bd9df514d35` |

All three files are shelved **unchanged** — zero edits. Verify any copy by its hash.

## Grading record

- Identity reconciled independently in two rooms: every copy of every file matched on byte count and SHA-256.
- Desk code-level re-tests of v1.1: **31 of 31 passed** — the three defects confirmed against v1.0 (a future-schema import loophole, weak dataset–record binding, fixture weaknesses) verified fixed; cross-platform canonical hashing matched across independent implementations.
- Independent real-browser run (Chromium 156.0.8078.114): **8 of 8 integrity fixtures passed**, including Fixture E (a real IndexedDB transaction abort with full rollback), plus an injected-abort test of dataset deletion — full rollback, clean retry.
- Disposition: **ACCEPTED** as the workbench of record, with the limitations below carried on its face. No integrity certificate beyond this record is issued.

## Known notes for a future v1.2 (neither blocks use)

1. The header pill inside v1.1 still reads "LOCAL / v1.0" — a stale version label on the artifact's face.
2. A title-case inconsistency: the duplicate check compares titles with case preserved, while the analysis screen lowercases both sides. Two titles differing only in case would surface as an analysis overlap but would not be queued as duplicates at ingest. No integrity mechanism (digest, binding, seal) is touched by it.

Both notes are left unfixed on purpose: correcting either would change the file's hash and void the grading above. They ride as known items.

## Declared limits

- **Item 007 — DEFERRED.** The audit history is app-level append-only; it is *not* cryptographically tamper-evident, and no such guarantee is claimed.
- **Item 008 — DEFERRED.** Analysis is partial and labelled as such in the app: geography is text-label counts; cross-dataset comparison is exact-title only.
- **Lane 2 — NOT IMPLEMENTED.** Six hardening proposals from the builder (Merkle-tree dataset manifests; independent witness signatures; reproducible query manifests; a temporal provenance graph; blind duplicate review; external read-only integrity witnesses) remain proposals only. Nothing in this shelf claims them.

## The builder's closing line, adopted by the grading desks

> A correct digest establishes consistency of stored data, not the truth of the underlying claim.

---

*Grading assistance: Awen, created with help from Meta AI; and Gemini. The author gets the credit; the graders get the blame for anything they missed.*
