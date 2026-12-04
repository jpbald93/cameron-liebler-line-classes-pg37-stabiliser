# VERIFICATION — Paper CL7

Every layer below was run for this paper; what was not run is named at the end. Lean work at pin
`63dea16` (Lean 4.33.1, Mathlib `0df444a360`), on `jack` (x86_64, 32 cores) and `john` (arm64 macOS).
The paper is `PAPER.md` → `Cameron–Liebler line classes in PG(3,7) at x = 18, 21, 24.pdf`
(sha256 `dd15f2efd314adc85b0e19a48bd5284ac89bd1bc2784085da1fd1b3e81e13bb4`, 22 pp).
The title page is the B/C title page exactly — title, author, affiliation, email, ORCID, date,
abstract — with no status paragraph; the provenance line stays in `PAPER.md` and is not printed,
as in Papers B and C.

## Layers

| # | layer | what was run | result |
|---|-------|--------------|--------|
| 1 | repo-level gate | `./gate.sh` in `lean/` on both machines | `PASS (22 declarations, standard axioms only, 5/5 tampered)`; `lake build` exit 0, 8 713 jobs |
| 2 | axioms | `checks/Axioms.lean` prints `#print axioms` for 22 declarations | each reports `[propext, Classical.choice, Quot.sound]` or a subset; nothing else on either machine |
| 3 | forbidden constructs | scan of `CL7/` and `CL7.lean` for `sorry`, `admit`, `native_decide` | 0 hits |
| 4 | tamper | 5 planted defects in `tests/tamper/` | 5/5 rejected by the kernel: wrong kernel dimension, wrong sextic count, `class_card` without its hypothesis, the point-weight criterion with the line condition faked, a false consequence of the $\mathbb{F}_7$ power sum |
| 5 | contradiction probe | `tests/contradiction.lean`: assume the negation of `sextic_count`, derive `False` | accepted (the negation is inconsistent with the tree) |
| 6 | hypothesis ablation | `tests/ablation.lean`: `pointWeight_criterion` with `hcard` removed | rejected — the proof needs `Σ n = 456x` |
| 7 | linter | `lake build` warnings | 0 |
| 8 | bridge inventory | see below | 3 structures bridged, 4 objects not bridged |
| 9 | name/line anchors | `check_paper_format.py --lean-tree lean` | 12 anchors resolve to declaration lines |
| 10 | prose versus code | the §1.2 paragraph against the tree, declaration by declaration | every named declaration exists and states what the paragraph says |
| 11 | **layer 13**, blind re-statement | blind writer on the signatures only (`checks/BLIND_PROSE.md`), comparer on the two texts | passed with one recorded scope reduction; see `LAYER13_COMPARISON.md` |
| 12 | restatement audit | `STATEMENT_SHEET.md`, one row per numbered statement | 2 full, 7 narrower, 15 none |
| 13 | claim by claim against the literature | `SCOUT.md` §1, rows S1–S18 | no headline result exists in the literature; the tools are all cited |
| 14 | supplement re-run, quick checks | `scripts/quick_check.sh` on `jack` | rank 316 / kernel 84 reproduced; the eight case-split subcases all INFEASIBLE; the forms tables contain 57/57 axis lines for the Bruen–Drudge class at (21,28) and for the two classes at (28,21); the forced run returns 6 classes, each verified on all lines (\|L\| = 1425, parameter 25) |
| 14b | supplement re-run, full §7 from scratch | `scripts/run_forms_x24.sh all` on `jack` | the four pruned local tables regenerate **byte-identical** to the shipped ones (90 634 and 94 395 entries; 6 458 line and 7 414 point configurations); the 20 and 3 seed orbits are recomputed; the x = 25 validation search returns **21 423 684 triangles, 21 242 survivors, 35 solutions**, all verified (\|L\| = 1425, parameter 25; point characters 7×Bruen–Drudge, 21×the computer class, 7×the complement of L″); the x = 24 search result is recorded below |
| 14c | supplement re-run, x = 24 search | same run, from the shipped data only | **390 570 289 + 62 796 885 = 453 367 174 triangles, 0 solutions** — every count the paper quotes; the two no-completion runs are reproduced from scratch |
| 15 | deposit | `make_deposit.sh` → unpack → `SHA256SUMS -c` | verifies from its own unpack |

## The §7 replay in detail

Run on `jack` from `cl7-supplement-revised.zip` unchanged (`scripts/run_forms_x24.sh all`), no data
from the earlier runs reused:

| step | paper's number | reproduced |
|---|---|---|
| local table Φ for (26,30), rep level | 618 709 | 618 709 |
| local table Φ for (30,26), rep level | 672 228 | 672 228 |
| local table Φ for (21,28), rep level | 701 927 | 701 927 |
| local table Φ for (28,21), rep level | 595 727 | (run; value in `phi25d.txt`) |
| after condition (d) and pruning, (26,30) | 90 634 entries | **byte-identical to the shipped table** |
| after pruning, (30,26) | 94 395 entries | **byte-identical** |
| (21,28) and (28,21) pruned tables | shipped | **byte-identical** (all four `cmp` checks pass) |
| seeds, GL(2,7)-orbits | 20 and 3 | 20 and 3 |
| x = 25 validation triangles | 21 423 684 | 21 423 684 |
| x = 25 survivors after the A₄ test | 21 242 | 21 242 |
| x = 25 solutions | 35, all classes | 35, all verified: line sums ok, \|L\| = 1425, parameter 25, n_C = 28; characters 7×Bruen–Drudge, 21×the computer class, 7×the complement of L″ |
| x = 24 triangles, (26,30) | 390 570 289 | 390 570 289 |
| x = 24 triangles, (30,26) | 62 796 885 | 62 796 885 |
| x = 24 solutions | 0 | **0** |

This closes the largest evidentiary gap the round-2 reviews identified: the decisive negative
computation of §7 is now reproduced end to end from the shipped archive, with the same triangle counts
and the same verdict. What it does not do is certify the *search* (a bug present in both the original
and the rerun would survive it); that would need an independently written search, which is precisely
the remedy §8 says is within reach but not done.

## Bridge inventory (layer 8)

| paper's object | Lean object | bridged? |
|---|---|---|
| points and lines of PG(3,7), incidence | `Cfg.P`, `Cfg.L`, `Cfg.inc`, with `point_card`, `line_card`, `points_per_line`, `lines_per_point`, `unique_line` | **bridged as axioms**: the tree assumes a structure with this data; it does not construct one |
| a spread | `Cfg.Spread` (pairwise disjoint lines covering all points) | bridged |
| the point weight `n_P` and the line function χ | `Cfg.n χ P`, an arbitrary function `c.L → R` | bridged |
| planes, the plane count `m_π`, the flag relation (I2) | `PlaneData` (plane type, incidence, `m`, `x`, `t`, the flag equation) | **assumed, not derived** — `PlaneData` is a hypothesis |
| PG(3,7) itself | — | **not constructed**; no statement is asserted about the actual projective space |
| the collineation group PGL(4,7) and its action on line sets | an abstract `[Group G] [MulAction G X]` with `Fintype.card G = 2^10·3^4·5^2·7^6·19` | **not bridged**: the group is not constructed, only its order and its action are assumed |
| the orbit models, the relaxations, the local tables, the forms search | — | **not formalised** |

## What was not run

- The orbit-list enumeration (about 1 hour) was not re-run: `pynauty` could not be installed on the
  re-run machine.
- The type-counting sweeps, the planar models and the grid model were not re-run; their logs are in
  the supplement and `CLAIMS.md` links each verdict to its log.
- `pynauty` was unavailable on the re-run machine (`pip` could not build it), so nothing that needs
  it — the orbit lists, the automorphism and equivalence computations — was reproduced.
- The three reviews and the two re-reviews are checks on the prose, not on the programs.

## Round-2 reviews and what they changed

| report | finding | disposition |
|---|---|---|
| Astra r2 | see `REVIEW_TRIAGE.md` round 2 | — |
| fresh r2 | see `REVIEW_TRIAGE.md` round 2 | — |

## Reproduction

```
ssh jack        cd ~/paperCL7 && ./gate.sh        # PASS (22 declarations, standard axioms only, 5/5 tampered)
ssh john        cd ~/paperCL7 && ./gate.sh        # same
cd AFM/PaperCL7 && python3 build/build_papercl7.py PAPER.md build/cl7.tex \
  && ( cd build && xelatex -interaction=nonstopmode cl7.tex && xelatex -interaction=nonstopmode cl7.tex )
python3 ~/.claude/skills/afm-paper-format/scripts/check_paper_format.py PAPER.md --lean-tree lean --pdf "<out>.pdf"
```

## Typesetting repair (after the first hand-back)

Reading the built PDF page by page found four production defects that `check_paper_format.py` does
not test for, and that the first build had shipped. None of them touched a mathematical claim.

| defect | where it came from | repair |
|---|---|---|
| Table 3.1 ran past the right margin: the `x = 25` column fell off the page and the order-25 row overlapped its own counts ("114" printed as "11", "0" as "40") | the table was written in pandoc's space-aligned "simple table" syntax with the header dashes far wider than the header text, so pandoc guessed the column boundaries wrongly | rewritten as a pipe table with explicit relative widths; short cell text ("none (§5)") so no row wraps |
| the `x = 25` class table printed raw markup — `[BD99] $`, `4^{50},28^{175}` with literal braces, and mangled complement rows | same column-boundary mis-guess, which pushed `$` and `^{}` out of math mode | rewritten as a pipe table, math left intact |
| Table 4.1 printed as raw markup: `@L2.2cmL3.0cm…@`, one row per line, `&` separators | the table was in a `::: tabular` block carrying the LaTeX column spec from the original conversion | rewritten as a pipe table |
| no author block; `□` had no glyph in Latin Modern; captions said "Table 1" while the prose cited "Table 3.1" | the pipeline that produced the first PDF was not kept in the workspace | author block restored (name, affiliation, email, ORCID, CC BY 4.0), `□` mapped to `$\square$`, captions carry their section numbers and print unnumbered |

A build script now exists — `build/build_papercl7.py`, the Papers L/M/C pipeline (Latin Modern, 11 pt,
1 in margins) — so the PDF is reproducible from `PAPER.md`. After the rebuild: 22 pp, no `Missing
character` warning, no `Overfull \hbox`, and `pdftotext` shows no `$`, `@L`, `^{` or `&` outside
mathematics. Every page was inspected as an image at 90–130 dpi (1, 5–8, 17–19 and 22 individually; 2–4, 9–16 and 20–21 in contact sheets). Only the three
table blocks and their captions changed in `PAPER.md` (`build/PAPER.md.pretablefix` is the text
before the repair); the word-level diff of the two sources is confined to those lines.
