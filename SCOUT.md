# SCOUT — Cameron–Liebler line classes in PG(3,7) at x = 18, 21, 24: trivial stabiliser

**Date:** 2026-12-03 · **Paper:** `incoming/cl7-paper-revised.pdf` (16 pp, revised 3 December 2026), supplement
`incoming/cl7-supplement-revised.zip` · **Tools:** arXiv API (`export.arxiv.org`), zbMATH Open API
(`api.zbmath.org`), OpenAlex, hexagonmath.org search, GitHub code search (all languages and `language:Lean`,
authenticated as `jpbald93`), atlas-lean `WantedExt` tree (sparse clone, 4 918 files), Mathlib at pin
`0df444a360` (on jack), general web search, Ihringer's survey (arXiv:2411.16288, local PDF), Gavrilyuk–Matkin
(arXiv:1803.10442, PDF) · **Classification:** see the verdict table · **Timing:** **before** any Lean file, any
framing and any drafting in this pipeline (the paper itself is Josh's; this scout is the gate for what we may
claim about it).

## 0. Dated log (order the checks ran)

| # | what | command / URL | result |
|---|------|---------------|--------|
| 1 | arXiv, all fields, `Cameron-Liebler`, newest first | `export.arxiv.org/api/query?search_query=abs:%22Cameron-Liebler%22&max_results=80&sortBy=submittedDate` | 33 entries; newest relevant 2503.08260 (CL sets of generators in Q⁺(5,q), 2025-03) and the Ihringer survey 2411.16288. **Nothing on q = 7 stabilisers or on x = 18/21/24.** |
| 2 | arXiv, `PG(3,7)` AND `line class`; `Cameron-Liebler` AND `q = 7`; `… AND stabiliser`; `… AND rigid` | same API, four queries | 0, 0, 1 (2608.11993, contextuality — a false positive on “stabiliser”), 0 |
| 3 | zbMATH Open, `Cameron-Liebler`, 2 pages (51 records) | `api.zbmath.org/v1/document/_search?search_string=Cameron-Liebler&results_per_page=60&page=0,1` | full record list read; 2023–2026 items: D'haeseleer (permutation groups), Ihringer survey, regular ovoids/regular sets (2025), Klein quadric (2026), two non-existence results (2025), Johnson scheme degree (2025). **None on q = 7 or on stabilisers.** |
| 4 | zbMATH Open, `PG(3,7) line class`, `Cameron-Liebler 7 stabilizer` | same API | 3 and 1 records, all unrelated (flocks 1990; strongly regular graphs 2022; permutation groups 2024) |
| 5 | OpenAlex, `title.search:"Cameron-Liebler"`, 2023–2026 | `api.openalex.org/works?filter=title.search:…` | 6 works; all in the zbMATH list. Nothing new |
| 6 | hexagonmath.org search | `hexagonmath.org/search?q=Cameron-Liebler&type=works` | **0 works** ("No works match those fields") |
| 7 | GitHub code search, all languages: `Cameron-Liebler` (54), `CameronLiebler` (1), `cameron_liebler` (1) | `gh api -X GET search/code -f q=…` | all hits are bibliographies, arXiv RSS dumps, paper databases, or two adjacent AI-math repos (below). **No formalisation, no q = 7 computation.** |
| 8 | GitHub code search, `language:Lean`: `CameronLiebler`, `Cameron-Liebler` | same | **0 hits.** Only Lean-adjacent hit is `paulklemstine/Lean/Demos/existence_of_non_trivial_boolean_degree_one_functi.py` — a *Python* demo script about Boolean degree-1 functions, not a Lean development |
| 9 | GitHub, `Isabelle`: `Cameron-Liebler` | same | **0 hits** |
| 10 | atlas-lean `WantedExt`, full tree | `git clone --depth 1 --filter=blob:none --sparse`, `grep -ril "cameron\|liebler\|line class of"` | 4 918 wanted files; hits are Peter Cameron as a *cited author* (matching, multiply transitive groups), nothing on Cameron–Liebler |
| 11 | Mathlib at the series pin | on jack, `grep -ril cameron Mathlib`, `grep -ril "Grassmann" Mathlib/Combinatorics` | **nothing**: no projective-space line-class development, no CL notion, no Grassmann-graph scheme. Mathlib has `LinearAlgebra/Projectivization` only |
| 12 | formal-conjectures / compfiles / ICML-26 Lean challenges | `gh api search/code repo:… Cameron` | 5 hits in formal-conjectures, all Erdős-problem files citing Cameron as an author; 0 in compfiles; 0 in the ICML-26 set |
| 13 | Ihringer survey, full text | local `AFM/PaperCL/survey_pdf.txt` | §5.1 inventory of examples, Theorem 5.1 (q ∈ {2,3,4,5} classification), §5.2 open cases. **The survey contains no statement about automorphism groups of CL classes, and no q = 7 result.** |
| 14 | Gavrilyuk–Matkin, PG(3,5) (arXiv:1803.10442), §5 | local PDF | they reduce q = 7 to x ∈ {18,21,24,25}; for x = 18 the pattern system has **5 solutions** and they state they are "not aware of the existence of" a class with x = 18 — "the smallest open case". For 21, 24, 25 the system is underdetermined (138/45, 178/58, 190/62). **This is the exact frontier the paper attacks.** |
| 15 | Josh's own earlier CL papers, checked for restatement | `AFM/PaperA/PAPER.md`, `AFM/PaperB_new/PAPER.md`, repos `two-intersection-sets-odd-square-order`, `cameron-liebler-line-classes-affine-two-intersection-sets` | Paper A: two-intersection sets in AG(2,q), q odd square. Paper B: CL classes with x = (q²−1)/2 **for q ≡ 1 (mod 4)** — q = 7 is excluded (7 ≡ 3 mod 4), so B does not touch x = 24 at q = 7. **No overlap; neither states anything about stabilisers.** |
| 16 | earlier scout in this series | `AFM/PaperCL/SCOUT.md` (2026-12-01) | that scout was for a *classification* at q = 7 (`NONE-FOUND` for the classification). The present paper is a rigidity theorem, a different claim; that scout's record is reused in §2 below |
| 17 | adjacent 2026 AI-math activity at q = 7 | GitHub code search hits read in full: `LeeMarshall1113/ai-math-results` (`pg39-type25`, sets of type (2,5) in PG(3,9)) and `yuubinnkyoku/kyouen-researches` (`tau-q7-and-w35-census-20261202`, blocking sets in W(3,7)) | both are different objects (point sets in PG(3,9); blocking sets in the symplectic W(3,7)). **No overlap**, but they show others are computing in PG(3,7) in late 2026, which is why the verdict below is scoped to *what was found in the sources searched* |

## 1. Verdict rows — one per statement we intend to claim

Numbering follows the paper (revised 3 December 2026). “Our proof” always means the paper's.

| # | statement | verdict | evidence / locator |
|---|-----------|---------|--------------------|
| S1 | **Theorem 1.1.** A CL line class of PG(3,7) with x ∈ {18,21,24} (or 32,29,26) has trivial stabiliser in PGL(4,7) | `NONE-FOUND` | no arXiv, zbMATH, OpenAlex, Hexagon or GitHub item states any rigidity/non-existence-of-symmetry result for CL classes at any q; Gavrilyuk–Matkin §5 stops at “smallest open case” and says nothing about stabilisers |
| S2 | **Theorem 1.2(1).** Only the trivial CL classes of PG(3,7) admit a collineation of order 19 | `NONE-FOUND` | as S1; the order-19 subgroup is the cyclic group of order q²+q+1 = 57's 19-part, used by Rodgers/Feng et al. *constructions* — no exclusion is published |
| S3 | **Theorem 1.2(2).** A non-trivial CL class of PG(3,7) fixed by an order-7 element has x = 25, and the element has Jordan type (3,1) | `NONE-FOUND` (the positive half is known) | that x = 25 classes *are* fixed by type (3,1) elements follows from the known stabiliser orders (Bruen–Drudge, 117600; Cossidente–Pavese; the computer class) — the *exclusion* of x = 18,21,24 for order 7 is new |
| S4 | **Theorem 1.2(3).** A non-trivial CL class fixed by an order-5 element has x = 25 | `NONE-FOUND` | the divisibility step (5 ∤ x excluded) is elementary and unpublished as a statement; the conclusion at q = 7 is new |
| S5 | **Lemma 2.1.** Point-weight criterion: n is a point-weight function of a class with parameter x iff Σ_{P∈ℓ} n_P ∈ {8x, 8x+56} for every line and Σ n_P = 456x | `EXISTS-PARTIAL` | the *criterion* is the classical equivalence “χ ∈ row space of the incidence matrix” (Cameron–Liebler 1982; Penttila 1991) plus the weighted form used in Gavrilyuk–Matkin §5. The paper's packaging as an integer model is its own; cite it as a known tool, never as new mathematics |
| S6 | **Lemma 2.2.** n_P − x ≡ F(P) (mod 7) for a quaternary sextic F, and the mod-7 kernel of the incidence matrix is exactly the 84-dimensional space of sextics (rank 316) | `EXISTS-PARTIAL` | the rank 316 is Hamada's formula (1968), classical; the identification of the kernel with degree-p−1 forms is the classical generalized-Reed–Muller/dual-code statement (Assmus–Key Ch. 5). The *use* for CL classes at q = 7 and the p < 200 computation in §9 are the paper's. **Do not claim the rank or the code identification as new** |
| S7 | **(I4) pattern identity** with K(x,χ) = rS₂ + S²/r + 2χS − rχ | `EXISTS-PARTIAL` | built on Gavrilyuk–Mogilnykh's pattern results (t_ij + t_kl = t_il + t_kj, Σt² = S₂) as cited; the closed form K(x,χ) appears to be new packaging. Cite the inputs |
| S8 | **(I1), (I2), (I5)** line/pencil/star identities | `EXISTS-PARTIAL` | (I1) is Penttila's (1) and its dual; (I2) is standard (Penttila; Gavrilyuk–Metsch) and is used throughout the q ≤ 5 classification; (I5) is an elementary second-moment count |
| S9 | **(I3) modular equality** x(x−1)/2 + n(n−x) ≡ 0 (mod 8) | `EXISTS-FULL` | Gavrilyuk–Metsch, JCTA 127 (2014). Used as a tool; the paper cites it |
| S10 | **Metsch's bound** (no classes with 2 < x < q√q/2 − …), and the q ≤ 5 classifications | `EXISTS-FULL` | Metsch 2014; Drudge 1999 (q=3); Govaerts–Penttila 2005 (q=4); Gavrilyuk–Matkin 2018 (q=5). Cited; not claimed |
| S11 | **Table 3.1 / §3.** The orbit model's verdicts for orders 19, 5, 7 and the order-25 consistency row | `NONE-FOUND` as a table, `EXISTS-PARTIAL` for its inputs | no published table of H-invariant CL classes at q = 7 exists; the method is the standard orbit/orbit-model technique of the q ≤ 5 papers |
| S12 | **§3, x = 25 under type (3,1):** 1895 invariant classes, six up to collineation, point characters matching [5] | `EXISTS-PARTIAL` | the six classes themselves are published (Bruen–Drudge; Cossidente–Pavese §2 and Remark 3.16; the computer class). The enumeration is new but explicitly **not** a classification, and the paper says so |
| S13 | **Lemma 4.1 (parity for homologies, p = 2, 3)**, **Lemma 4.2 (plane check)**, **Lemma 6.1 ((2,2) parity)** | `NONE-FOUND` | elementary but unpublished as lemmas; they are the paper's own tools |
| S14 | **Lemma 7.1 (forms description) and its converse**, Definition 7.2 (Φ), Lemma 7.3 (symmetry reductions) | `NONE-FOUND` | the sextic/forms description of CL classes at q = 7 does not appear in the literature; §9 proposes the p-general extension as a remark, not a theorem |
| S15 | **Theorem 7.4.** No CL class with x = 24 is fixed by an involution homology | `NONE-FOUND` | as S1 |
| S16 | **Proposition 7.5.** Independently of Theorem 7.4, the stabiliser of a class with x = 24 has order ≤ 2 | `NONE-FOUND` | the group-theoretic argument (unique involution, cyclic or generalised quaternion, square-root obstruction in GL(4,7)) is not in the literature |
| S17 | **§9 remark.** For every prime p < 200, the mod-p kernel of the point–line incidence matrix of PG(3,p) is the space of forms of degree p−1 | `NONE-FOUND` as a computation | the *rank* is Hamada's; the equality “kernel = forms” for all p < 200 is a computed check reported as an expectation, correctly flagged as such |
| S18 | **§9 remark.** Gavrilyuk–Matkin's five x = 18 patterns combined with the local methods is “a natural next step” | `EXISTS-FULL` for the five patterns (Gavrilyuk–Matkin §5, data in their [10]) | the paper claims no result here, only a direction |

### Series check (the brief's extra requirement)

- **Paper A** (`two-intersection-sets-odd-square-order`): sets meeting every line of AG(2,q) in one of two values, q odd square. It uses CL classes as an input (Rodgers' construction), and proves nothing about CL classes at q = 7. **Not a restatement.**
- **Paper B** (`cameron-liebler-line-classes-affine-two-intersection-sets`): CL classes with x = (q²−1)/2 **for every q ≡ 1 (mod 4)**. q = 7 ≡ 3 (mod 4) is outside its range, so the parameter x = 24 = (7²−1)/2 is *not* constructed there. **No contradiction with S1 and no restatement.** (This is worth one sentence in the paper's introduction: the only parameter of the form (q²−1)/2 at q = 7 is x = 24, and the family does not apply at q = 7 since 7 ≢ 1 mod 4.)
- **Paper CL (2026-12-01 scout)**: classification at q = 7 was the target, and that scout returned `NONE-FOUND` for a classification. This paper does **not** classify: it proves rigidity of any class at x = 18, 21, 24 and characterises the order-5/7/19 symmetries. The open problem in `AFM/PaperCL/SCOUT.md` §5 is untouched, so the two do not compete.

## 2. Competitor sources read in detail

1. **Ihringer, *A Survey of Cameron–Liebler Sets and Low Degree Boolean Functions in Grassmann Graphs*, arXiv:2411.16288** (read as PDF in full, 1 411 lines of extracted text). §5.1 lists the known constructions with their parameters and stabiliser behaviour where known (Bruen–Drudge |Stab| = 117 600 at q = 7 from the q = 5/7 tables; Cossidente–Pavese for q ≡ 1 mod 4; Rodgers' affine sporadics at q = 27, 32). Theorem 5.1 is the q ∈ {2,3,4,5} classification. **§5.2 states that in J_q(4,2) a classification is out of reach in general and complete only for q ≤ 5; it never mentions automorphism groups as a tool, and never mentions q = 7 except as open.** Nothing in it anticipates S1–S4.
2. **Gavrilyuk–Matkin, *Cameron–Liebler line classes in PG(3,5)*, arXiv:1803.10442** (read as PDF). The exact frontier: §5 reduces q = 7 to x ∈ {18,21,24,25}, solves the pattern system for x = 18 (5 solutions, Gurobi, 16 319 s), and states “we are not aware of the existence of CL line classes with parameter 18 in PG(3,7), and so these solutions represent the smallest open case”. **No statement about stabilisers; no exclusion.** This is the paper's starting point and it is correctly cited.
3. (Adjacent, read to rule out overlap) **`LeeMarshall1113/ai-math-results`**, `results/pg39-type25` — a computer-assisted proof that no (2,5)-set exists in PG(3,9), SAT + LRAT + CakeML checker. Different object, different space. **`yuubinnkyoku/kyouen-researches`**, `tau-q7-and-w35-census-20261202` — blocking sets in W(3,7), 400 points / 400 lines but the symplectic polar space, not PG(3,7). **No overlap.**

## 3. Published mathematics around the question (not formalisation)

- CL line classes of PG(3,q) were introduced by Cameron–Liebler (1982); the equivalent conditions used here are Penttila (1991) and the survey.
- Existence: Bruen–Drudge (1999), x = (q²+1)/2; Cossidente–Pavese (2019); Gavrilyuk–Matkin–Penttila (2018); De Beule–Demeyer–Metsch–Rodgers (2016); Feng–Momihara–Xiang (2015), x = (q²−1)/2 for q ≡ 1 mod 4; Feng–Momihara–Rodgers–Xiang–Zou (2021), x = (q+1)²/3; Rodgers (2013) computer examples.
- Non-existence: Metsch (2014); Gavrilyuk–Metsch modular equality (2014); Gavrilyuk–Matkin q = 5 (2018) and their §5 reduction at q = 7.
- Classification: q = 3 (Drudge 1999), q = 4 (Govaerts–Penttila 2005; Gavrilyuk–Mogilnykh 2014), q = 5 (Gavrilyuk–Matkin 2018).
- The q = 7 classification remains open. **The rigidity question — whether a hypothetical class at x = 18/21/24 could have a prescribed automorphism — is asked nowhere in this literature.** That is precisely the gap S1–S4 fill.
- Formalisation: no CL development exists in Lean, Coq, Isabelle, HOL Light or Mizar (log rows 7–12). Mathlib at `0df444a360` has projective spaces but no line-class or Grassmann-scheme theory.

## 4. Gaps of this search

- **Journal-only venues** (J. Combin. Des., Des. Codes Cryptogr., FFA, Innovations in Incidence Geometry, JCTA) were reached only through zbMATH/OpenAlex metadata and citations, not by reading every 2025–2026 issue. A rigidity result published in 2026 outside arXiv, zbMATH and OpenAlex would be missed; that combination is unlikely but possible.
- **Google Scholar** was not queried directly (no API); OpenAlex covers most of it.
- **Theses**: Mannaert's 2025 thesis and Rodgers' thesis are known to exist; their texts were not downloaded. Neither is indexed as containing a q = 7 rigidity statement by zbMATH or OpenAlex.
- **No competitor tree was compiled**: the Lean and Isabelle searches returned zero hits, so there was nothing to compile. The atlas-lean tree was read, not built.
- **Chinese-language and other non-English literature** was not searched beyond zbMATH's coverage.
- The adjacent 2026 AI-math repos (row 17) were read at README level only; they are different objects, and a full read would not change the verdicts.

## 5. What the paper may claim, and what it may not

**May claim.**
- S1–S4: the rigidity theorems, as `NONE-FOUND` in the literature, with the computer-assisted caveat stated in §8 exactly as the paper states it.
- The tools S5–S9 as *tools*, each with its citation, never as new mathematics.
- S13–S16 as new lemmas of the paper's own method.
- The q = 7 x = 25 enumeration (S12) only as a computation that finds the known classes and **explicitly not** as a classification.

**May not claim.**
- That CL classes at q = 7 with x = 18/21/24 do not exist — the paper proves only that they would be rigid. The abstract and §9 must keep this distinction sharp (they do, as of this revision).
- That the mod-7 rank 316, the kernel = sextics identification, or the modular equality are new (all classical, S6/S9).
- Any statement about x = 25 classes beyond the six found, or about q = 7 x = 18 existence.
- Priority over a 2026 journal-only rigidity paper, should one exist (see §4).

**Framing consequence for the paper.** The introduction should say in one sentence that the parameter x = 24 coincides with (q²−1)/2 at q = 7 but the known (q²−1)/2 family requires q ≡ 1 (mod 4) and so gives nothing at q = 7; this is exactly the kind of near-miss a referee will look for. (Carried to REVIEW_TRIAGE as a framing finding.)
