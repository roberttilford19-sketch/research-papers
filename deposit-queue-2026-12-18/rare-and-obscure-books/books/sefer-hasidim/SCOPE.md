# SCOPE — Sefer Hasidim: a bounded build proposal for Robert's ruling

Prepared 2026-10-14. SCOPING ONLY. Nothing in this file is decided; every open
point is listed as **PENDING ROBERT** in §5. Companion files: SOURCE-PIN.md,
PRIMACY-CHECK.md.

## 1. What the build would be

A complete English translation of *Sefer Hasidim* (Book of the Pious), made from
a public-domain Hebrew copy-text, in the house manner: the pietists' own text
whole and in its own order, scholarly credit up front, honest apparatus, no
crowns. The primacy position (PRIMACY-CHECK.md): no complete English translation
was found after research; the existing English books are a 167-page partial
(Singer 1971), a thematic study (Kramer 1966), excerpts in scholarly monographs
(Marcus), and an abridged topical reorganization (Finkel 1997).

## 2. Copy-text recommendation

**Recommended: the Parma recension (SHP), via Wistinetzki's 1891 edition**
(Berlin, Mekize Nirdamim — public domain; scan and OCR already pinned in
`sources/`, SHA-256 in SOURCE-PIN.md). Reasons:

1. It is the only form of the work that can honestly be called "the whole book":
   1,983 paragraphs against the Bologna tradition's 1,178 — the Parma text
   carries roughly two-thirds more material, including whole topical blocs the
   printed tradition dropped.
2. Its scholarly edition is cleanly public domain (editor d. 1908), unlike the
   modern Margaliot edition (1957), whose edited text and notes remain in
   copyright and must not serve as a base.
3. The Bologna readings are not lost by this choice: SHB is short, fully online,
   and its variants can ride in the apparatus where they change the sense (the
   Bombelli precedent: copy-text from one witness, variants in apparatus).

**The honest alternative** is the Bologna recension (the text Jews actually read
for 350 years; ~115,165 Hebrew words measured — about 55–60% of the Parma job).
It is the smaller, historically-received book. SCOPE presents Parma as the
recommendation; the choice itself is Robert's (§5.1).

## 3. Size estimates (measured, not guessed)

| | Paragraphs | Hebrew words | English equivalent (est. ×1.3) | Printed size (est.) |
|---|---|---|---|---|
| Parma (SHP) | 1,983 | ~190,000–210,000 (body text; the 1891 OCR file's ~300k tokens include Wistinetzki's introduction and apparatus) | ~250,000–275,000 words | ~650–750 pp. |
| Bologna (SHB) | 1,172 simanim | 115,165 (measured from the pinned Sefaria pull) | ~150,000 words | ~400 pp. |

For scale inside the house: Bombelli I–III finished at 241,151 words; Gray at
~40,000. A Parma Sefer Hasidim is a Bombelli-scale commitment; a Bologna one is
roughly two-thirds of that. Estimates carry OCR-noise error bars of ±10%.

## 4. Slice plan (if approved)

- **Phase 0 — Source preparation (no translation).** Clean the Wistinetzki OCR
  against the NLI page images (the raw OCR is noisy); build the paragraph
  alignment table SHP ↔ SHB; verify the Parma paragraph census against the
  printed numbering (resolves the 1,903 vs 1,983 counting question for our own
  text, SOURCE-PIN recheck R-1/R-2 folded in).
- **Phase 1 — Pilot.** SHP §§1–50 in full house dress: translation, headnotes,
  SHB-variant apparatus, glossary seeds. Robert reads the pilot and rules
  go / adjust / stop before any bulk work — the same gate Gray passed.
- **Phase 2 — Rolling tranches.** ~100 paragraphs per tranche, translated then
  independently audited (house verify loop), manifest-hashed per tranche. The
  work's own topical blocs (fear of God; repentance; Sabbath; tefillin and
  books; study; charity; parents; prayer; oaths) give natural tranche seams.
- **Phase 3 — Assembly.** Front matter (attribution per §5.6, dedication per
  §5.10, the recension note), SHP↔SHB concordance, glossary, index of topics.
  Nothing publishes without Robert's separate explicit word, as always.

## 5. PENDING ROBERT — every ruling this lane needs (none decided here)

1. **Copy-text:** Parma recension (recommended, §2) or Bologna recension?
2. **Duplicates:** the corpus repeats some passages two or three times in
   different places. Translate each occurrence in place (faithful to the
   witness), or translate once and cross-reference?
3. **Apparatus depth:** SHB variants in footnotes where they change the sense
   (recommended), variants silently noted, or a parallel-variant appendix?
4. **Numbering printed:** SHP paragraph numbers as primary, with SHB siman
   numbers in the margin/concordance — or SHB numbers primary for citability
   against Sefaria and the printed tradition?
5. **Corpus edges:** the Samuel-attributed opening (*Sefer ha-Yir'ah*, §§1–26)
   and Judah's Ethical Will travel with the work — in, as part of the corpus?
   (Recommendation: in; they are part of what the witnesses transmit.)
6. **Attribution wording** on the title page: "attributed to Judah ben Samuel
   of Regensburg and the Hasidei Ashkenaz circle" (the scholarly picture) vs.
   the traditional single-author credit.
7. **Edition title:** "The Book of the Pious" collides with both Singer's and
   Finkel's titles; alternatives (e.g., "The Book of the Pietists") are Robert's
   call, as series titles have been before.
8. **Hebrew text:** English only, or Hebrew facing/appended (the house has done
   both ways on other lanes)?
9. **Reviewer policy:** whether to seek a Hebrew-reading outside check at audit
   stage (Robert declined a human-reader requirement on the Chinese lane; the
   question is asked fresh here, not assumed either way).
10. **Dedication:** the house pattern credits the scholar up front — here the
    candidates are Wistinetzki (who gave the Parma text to print) or the
    pietists themselves. Robert's words, Robert's call.
11. **Timing vs. the announced scholarly translation:** Marcus's annotated
    Yale Judaica translation has been "in preparation" for years with no
    published volume found. Proceed regardless (recommended — in-preparation
    is not a publication), or hold? And, if it appears mid-build, whether to
    continue (house precedent: proceed on our own copy-text, note theirs
    honestly).
12. **Public wording:** any eventual cover/description language is bounded by
    PRIMACY-CHECK §3, and the check (incl. the French 1988 and Hungarian 2017
    rechecks, P-1/P-2) must be re-run before anything public is written.

## 6. Blockers and risks (stated plainly)

- **No blocker to scoping.** Source texts for either recension are lawfully in
  hand (pinned, hashed).
- **Effort risk:** Parma scope is Bombelli-scale; the pilot gate (§4, Phase 1)
  exists so Robert commits with the actual goods in view — the Mutien lesson,
  learned 2026-10-13 and applied here on purpose.
- **OCR risk:** Wistinetzki's 1891 type OCRs imperfectly; Phase 0 cleanup is
  real work, sized inside the lane, and the pilot will expose its true cost.
- **Primacy risk:** two non-English candidates (FR 1988, HU 2017) unresolved as
  to completeness; they do not touch the English verdict but bar any
  any-language wording until rechecked (PRIMACY-CHECK §3).
- **Scholarly-field risk:** PUSHD's transcriptions are registration-gated and
  their reuse terms unestablished; the build does not need them (Wistinetzki +
  Sefaria suffice) and must not scrape them absent a rights check.
