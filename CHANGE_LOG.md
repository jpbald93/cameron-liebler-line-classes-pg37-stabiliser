# CHANGE_LOG — Paper CL7, from the revised PDF of 3 December 2026 to the house version

Input: `incoming/cl7-paper-revised.pdf` (16 pp) and `cl7-supplement-revised.zip`, both as received
from Josh. Output: `PAPER.md` and `Cameron–Liebler line classes in PG(3,7) at x = 18, 21, 24.pdf`
(22 pp), in the AFM house format. The mathematics is Josh's; the changes below are the review fixes,
the house-format rebuild and the additions the pipeline required.

## Structure

* The paper is rebuilt in the house spine: title block, Abstract, §1 Introduction (1.1 the theorems,
  1.2 what is formalised in Lean, 1.3 what is not claimed), §§2–9 unchanged in numbering and content,
  §10 Verification, §11 Prior art, §12 What is not claimed, §13 Acknowledgements and use of AI,
  References.
* Josh's Appendices A–C became §10's evidence: A (tests on known solutions) is folded into §10's
  table and the "what was not run" paragraph, B (independent re-implementations) into §10 and §3,
  C (computational details) into §7 and §10. No mathematical content was dropped.
* Theorem numbering is unchanged (Theorem 1.1, 1.2; Lemma 2.1, 2.2; Lemma 4.1, 4.2; Lemma 6.1;
  Lemma 7.1, 7.3; Definition 7.2; Theorem 7.4; Proposition 7.5), so every cross-reference in Josh's
  text still points at the same statement. New: §4.4, Proposition 9.1.
* British spelling throughout (formalise, stabiliser, parametrisation); Josh's text was already
  British except for a handful of words.

## Content changes, by review finding

Each item is dispositioned in `REVIEW_TRIAGE.md`; the finding numbers there are in brackets.

1. **Abstract** (Astra 1, Opus 1): "a class fixed by a collineation of order 5 or 7 has x = 25" now
   says "a *non-trivial* class". Without it the statement is false for the empty class and stars.
2. **Abstract, §1** (Astra 3): "prescribing an automorphism group" → "prescribing a group of
   collineations"; the theorems concern PGL(4,7), and correlations are not tested.
3. **§1** (Astra 2): the sentence "the open parameters are x ∈ {18,21,24,25}" now separates what is
   excluded, what has existence settled (x = 25), and what is open where (classification at 25;
   existence at 18, 21, 24).
4. **§1** (Opus 7): the consequence about cyclic constructions now cites Rodgers only; [FMRXZ21]
   needs q ≡ 2 (mod 3) and is vacuous at q = 7, which the text says in parentheses.
5. **§2.4** (Astra 4): the order-3 list is now described as a list of subgroups, up to conjugation,
   scalars and choice of generator.
6. **§3, Table 3.1** (Astra 5, Opus 5): the order-25 row is "subgroup of a Singer group", and its
   x = 25 entry reads "exists (BD and BD^c found)" rather than "BD, BD^c".
7. **§3** (Astra 6): the independent implementation is now said to reproduce the line-orbit and
   fixed-line counts and the orbit-model verdicts for orders 5, 7, 19, 25 — not the order-2/3 rows.
8. **§4.3** (Astra 7): the orbit-list argument is rewritten: complementation is an equivariant
   bijection on orbits, not a symmetry of the pair conditions, and the equations are applied to the
   un-complemented data.
9. **§4.4 (new)** (Astra 8): placements, full-profile linking and the pruning rule, with the
   induction that a restriction of an actual class survives every pass, and the code pointers.
10. **§5** (Opus 6): the x = 24 homology paragraph now says that the second model leaves (18,30),
    excluded only by type counting.
11. **§6** (Astra 9): "the two pointwise fixed lines".
12. **§7** (Neon 1): the matrix lift in Proposition 7.5 is now M, not H (H is the stabiliser).
13. **§7.4** (Astra 10): the seed counts 90 and 18 are labelled as reduced-table counts, with the
    eight-labelled-restrictions convention stated; the orbit numbers 20 and 3 are unchanged.
14. **§7.4** (Astra 11): w ↦ cw is noted as already induced by GL(3,7) projectively, so the unused
    symmetry is the residual seed stabiliser, not an extra projective one.
15. **§7.4** (Opus 3): "agreement at a point" is defined as equality of the triple (B₆,B₄,B₂) at one
    fixed representative, with the (1, λ⁴, λ²) rescaling that makes any other convention unsound.
16. **§7.4** (Opus 4): the total Σ r_P = 1068 is stated to be checked on completions, and that
    omitting it would only enlarge the search.
17. **§7.5** (Astra 12): the x = 25 experiment is described as a regression test on a sample of known
    positive instances, not as a proof of completeness.
18. **§8** (Opus 2): a new paragraph states plainly that Theorem 1.1 is conditional on the
    correctness of the programs and solver runs.
19. **§9** (Opus 8, Neon 2, Astra's independent derivation): the p < 200 expectation is replaced by
    **Proposition 9.1** with a proof for every prime, plus the p < 200 computation as a cross-check.
    One sign in the derivation was corrected during checking: the line condition reads
    Σ_a f(u+av) = −f(u).
20. **§9** (Astra 13): a closing paragraph says what does not extend — the exact integer encoding,
    since counts can differ by p(p+1) with the same residues mod p and p+1.
21. **§10 (new)** (all three): the verification table, what was not re-run, and the statement-by-
    statement pointer to `STATEMENT_SHEET.md`.
22. **§11 (new)**: the prior-art record from `SCOUT.md`, with engines, counts, dates and coverage
    limits.
23. **§12 (new)**: what is not claimed, including the correlations point and the general-p caveat.
24. **§13**: the AI paragraph from `AFM/AI_USAGE_STATEMENT.md`, canonical sentences verbatim, with
    the paper's own counts appended (the scope variant for a paper whose results are not all
    formalised).
25. **§1.2** (this pipeline): a paragraph on the Lean development, with 12 `File.lean:NN` anchors at
    declaration lines, and an explicit statement that the tree does not construct PG(3,7) and that no
    theorem of the paper is formalised in full. Tightened after the layer-13 comparison found the
    earlier wording claimed the full Lemma 2.1, (I2) and the divisibility arguments.
26. **References**: reformatted in house style; Josh's 21 entries kept, no entry added or removed.

## What was not changed

- No proof, constant, table entry or numerical claim was altered. The three reviews found no
  mathematical error; the only mathematical change is the addition of Proposition 9.1, which replaces
  an expectation by a theorem and was checked independently.
- Josh's wording is kept wherever it was not touched by a finding; the prose has not been rewritten
  beyond the house conventions.
- The supplement (`cl7-supplement.zip`) is included unchanged, with its own `SHA256SUMS`.

## For Josh

Two things needed his word before this is published. **The hand-check clause in §13 is confirmed**:
Josh said "I handchecked" on 2026-12-03 (comet_message_id=14708917), so the canonical sentence stays
as written. The repository/Zenodo step remains his call by design.

## Typesetting repair (3 December 2026, after the first hand-back)

The first built PDF was 20 pp and its text was right, but three of its tables had been mangled by the
markdown table syntax they were written in, and the build that produced it was not kept. Reading the
PDF page by page found:

1. **Table 3.1 overflowed the text block.** The `x = 25` column was off the page, and the order-25 row
   label ran over its own counts, so `114` printed as `11` and `0` as `40`. Cause: pandoc's
   space-aligned "simple table" syntax with header dashes much wider than the header, so pandoc split
   the columns at the wrong places. Repaired as a pipe table with explicit widths, and the cell text
   shortened (`none (§5)`, `BD, BD^c`) so no row wraps; the caption now says the order-25 generator
   lies in a subgroup of a Singer group, not in a Singer cycle.
2. **The `x = 25` class table printed raw markup**: `[BD99] $`, `4^{50},28^{175},36^{175}`, and
   corrupted complement rows. Same cause. Repaired as a pipe table; the nine entries (six classes,
   three complements) are unchanged. It now carries the caption "Table 3.2".
3. **Table 4.1 printed as raw markup**: `@L2.2cmL3.0cm…@`, one row per line, `&` between cells — the
   LaTeX `tabular` column spec left over from the original conversion. Repaired as a pipe table.
4. **Title page and glyphs.** No author block (the house format has one: name, affiliation, email,
   ORCID, CC BY 4.0); `□` had no glyph in Latin Modern; captions were numbered "Table 1" while the
   prose cited "Table 3.1"/"Table 4.1". Author block restored, `□` mapped to `$\square$`, captions
   carry their section numbers and print unnumbered.

A build script now exists at `build/build_papercl7.py` (the Papers L/M/C pipeline: Latin Modern,
11 pt, 1 in margins, `xelatex` twice), so the PDF is reproducible from `PAPER.md`. After the repair:
22 pp, no `Missing character`, no `Overfull \hbox`, no raw markup in `pdftotext`, every page
inspected as an image. `build/PAPER.md.pretablefix` is the text before the repair; the diff is
confined to the three table blocks and their captions. No proof, constant, table value or numerical
claim changed — the only wording changes are the table cell abbreviations listed above.

5. **Title page format.** The first rebuilt PDF still printed a small italic status paragraph between
   the date and the abstract ("Final version … pinned at commit … publication … pending"). Papers B and
   C do not print that line: their build strips the provenance paragraph from the PDF while keeping it
   in `PAPER.md`. `build/build_papercl7.py` now strips it the same way, so the CL7 title page is the B/C
   title page exactly. The paragraph is unchanged in `PAPER.md`. Rebuilt: 22 pp, same text everywhere
   else, `check_paper_format.py` 0 failures / 1 accepted title warning.
   At Josh's request (4 December) the strip is now enforced rather than incidental: the build aborts
   if the provenance block is missing from `PAPER.md` or if any of its text reaches the typeset
   source, so the paragraph cannot reappear on a later rebuild. The block itself stays in `PAPER.md`,
   where `check_paper_format.py` requires it (check 1: a final paper must open with
   `*Final version, YYYY-MM-DD. …*` naming the pin), exactly as in Papers B and C; the enforced
   cut is at the typesetting step, and no printed page carries it.
