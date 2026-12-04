**Verdict: not yet ready for a referee in the form supplied.** I found no new counterexample to either headline theorem. I did find a false equality in the new proof of Proposition 9.1 and an incompatible numerical claim in the new verification record. The first has a short repair; the second needs to be checked against the actual run.

**The single most important remaining weakness is the auditability of the \(x=24\) homology exclusion.** A referee needs to be able to follow the passage from configurations to *labelled* tables, from reduced tables to the \(20+3\) seeds, and from those seeds to two exhaustive negative searches. The revision improves the explanation, but neither the manuscript nor the verification rerun supplied here closes that chain. My assessment is of the text; I have not inspected the archive, Lean tree or logs.

## 1. Disposition of the earlier findings

| # | Status | Evidence from the revision |
|---|---|---|
| 1 | **Closed.** | Abstract: “a **non-trivial** class fixed by a collineation of order 5 or 7 has \(x=25\).” |
| 2 | **Closed.** | §1.1: “For \(x=25\) existence is settled and only the classification is open.” |
| 3 | **Partly closed — MINOR.** | §12 correctly says “The theorems concern subgroups of \(\mathrm{PGL}(4,7)\), i.e. groups of collineations.” But §9 still says “any such class is rigid, so it cannot be found by prescribing a group,” and §1.3 still says “any such class would be rigid.” Use “has trivial collineation stabiliser” and “prescribing a nonidentity group of collineations” in those places too. |
| 4 | **Closed.** | §2.4: “up to the choice of generator … the list is a list of subgroups of order \(3\), not of elements up to conjugation.” |
| 5 | **Partly closed — MINOR.** | The order-25 entry now says “exists (BD and BD\(^{c}\) found).” The needed premise for semiregularity is also present: “An element of order \(5\) fixes no line.” The missing step is one sentence: a shorter orbit under the cyclic group of order 25 would have a stabiliser containing its subgroup of order 5. |
| 6 | **Closed as to the scope of the independent solve.** | §3 distinguishes “the orbit-model verdicts for orders \(5,7,19\) and \(25\)” from the verdicts for orders 2 and 3, which “are not covered by that re-implementation.” |
| 7 | **Closed.** | §4.3: “one undoes the complement where necessary … and tests every condition **for the original \((x,s,t)\)**.” |
| 8 | **Partly closed — MAJOR.** | §4.4 now says “realisable by some placement and some labelling,” gives the survival argument “by induction on the passes,” and identifies `combo.py`, `planechk.c` and `phi_prune2.py`. The finite objects being linked and the actual count equations are still not specified consistently; see below. |
| 9 | **Not addressed — NIT.** | §6 still says “the two fixed lines (the eigenspaces).” They are the two **pointwise** fixed lines. |
| 10 | **Not addressed for the seeds — MINOR.** | §7.3 distinguishes reduced and unreduced counts for the **whole** table. But §7.4 still says “\(90\) elements of the table … in \(20\) orbits” and “\(18\) elements … in \(3\) orbits.” Neither 90 nor 18 can be the size of the full invariant seed subset: the distinguished direction maps each orbit onto eight directions. Label the two reduced counts, give the two expanded seed counts, and specify how substitutions on the three binary forms produce the labelled lookup entries. |
| 11 | **Not addressed — NIT.** | §7.4 still lists “\(w\mapsto cw\)” among “the remaining symmetries.” Projectively this is \(v\mapsto c^{-1}v\), already in the indicated \(\mathrm{GL}(3,7)\). What need not be used is the full residual stabiliser after fixing seed data. |
| 12 | **Not addressed — MINOR.** | §7.5 still introduces “sampling random elements of the stabilisers” with “To test completeness,” and §8 says “tested for soundness and completeness on \(x=25\).” The useful measured result is more precise: **all 305 sampled positive pairs were recovered up to collineation**. That does not test coverage of an unsampled seed orbit or a missing labelled entry. |
| 13 | **Closed as to the generalisation.** | §9: “two admissible counts can differ by \(p(p+1)\) … so a general forms description needs lift variables.” The new proof of the separate kernel assertion has an error, discussed below. |

**What is still missing in #8.** §4.3 calls \((T,t_Q,X_Q)\) a point profile. §4.4 instead says a point profile is that triple “together with the multiset of its eight line profiles,” and defines a line profile in terms of its eight point profiles. Read literally, these definitions are recursive. Then §7.3 again calls the triples themselves “the full profiles \((T,t_Q,X_Q)\).” This matters because deleting a *configuration* is not the same as deleting the last configuration supporting a *profile triple*.

There is a short way to make the intended linking check auditable. If \(a,b\) are point and line triples, \(c,d\) are refined configurations of respective own types \(a(c),b(d)\), and \(N_b(c),N_a(d)\) are opposite-type multiplicities, the flag-balance equation is
\[
\sum_{c:\,a(c)=a}u_c N_b(c)
   =\sum_{d:\,b(d)=b}w_d N_a(d)
   \qquad\text{for each }(a,b).
\]
State this equation, or the actual one if different. The current wording, “the number of lines of profile \(\alpha\) through \(Q\) equals the multiplicity of \(\alpha\) in the point profile of \(Q\),” does not specify a constraint on the program variables \(u_c,w_d\). Likewise, state what opposite configuration must still exist to support a required incidence in a pruning pass. For the placement check, distinguish the **eight directions** from the **24 orbits of noncentral affine lines**, and confirm that both the labelled line equations and the eight direction-total equations of Lemma 4.2 are tested. The reported equality of the surviving *configuration sets* remains a useful check, not an equality test for labelled lookup tables. I am not alleging that the code uses a false constraint.

## 2. New findings

1. **MAJOR in Proposition 9.1, readily repairable — the proof changes the right-hand side of an identity.** It says
   > “\(f(v)+\sum_{a\in\mathbb F_p}f(u+av)=0\), that is \(\sum_a f(u+av)=-f(u)\).”

   The right-hand side is **\(-f(v)\)**. The next paragraph relies on the same error: “the right-hand side \(-f(u)\) does not involve \(v\).” For a quick diagnostic, put \(v=0\): the left side is zero, not generally \(-f(u)\).

   The proposition survives. With the correct right-hand side, use that \(u^{e-b}v^b\) has **positive \(u\)-degree**, since \(|e|>|b|=p-1\), whereas \(-f(v)\) has none. Its coefficient on the left is \(-c_e\prod_i\binom{e_i}{b_i}\ne0\), where \(c_e\) is the coefficient of \(X^e\). No other exponent contributes, and the polynomial is individually reduced in the \(u,v\) variables. This repairs the contradiction for every prime. The error does not invalidate Lemma 2.2, which has its own rank argument at 7.

2. **MAJOR in the verification record — the reported forced-search sums do not match its parameter and pair.** §10 says:
   > “the forced run returns 6 classes, each with line sums 18 or 25, \(|L|=1425\) and parameter 25 — reproduced.”

   The forced run of §7.5 is at \(x=25\), \((s,t)=(21,28)\). Here \(n_P\equiv28\equiv4\bmod 8\), so in the stated forms convention \(n_P=4+8r_P\). By (I1),
   \[
   32+8\sum_{P\in\ell}r_P=200+56\chi(\ell).
   \]
   Thus the \(r\)-sums must be **21 or 28**; the raw point-count sums must be **200 or 256**. The quoted **18 or 25** are the \(r\)-sums of the \(x=24,\ (26,30)\) case. The size \(1425=57\cdot25\) is consistent with \(x=25\). Inspect the checker output and say which quantity it tested. This may be a transcription error, but the row cannot stand as a reproduced check as written.

3. **MAJOR evidentiary gap — the verification section does not provide the decisive negative computation for review.** The front matter says “Publication of the repository and of the archive is pending.” §10 explicitly places “the \(20+3\) seeds of the \(x=24\) search” and “the construction of the full local tables” under **“not re-run here.”** Re-solving the eight case-split models and checking that known restrictions belong to existing tables test different steps. Neither checks that the tables were generated without omissions or that the two negative searches covered them. This is not evidence that the runs failed. It is why access to the pinned artifacts, case manifests, labelled-table generation and per-seed replay commands is necessary **at referee time**, not after publication. An independent replay or rejection trace would strengthen the submission; a formal certificate is not the only acceptable remedy.

4. **MAJOR overclaim about prior art, not about the headline theorem.** §11 says the searches did not find
   > “any statement about the *stabiliser* of a Cameron–Liebler class at any \(q\).”

   The manuscript itself cites a class of “[CP19 Thm. 3.9], **whose stabiliser contains elements of this type**,” discusses known construction groups, and compares stabilisers at \(x=25\). A known subgroup fixing a constructed class is already a statement about its stabiliser; it need not be a rigidity theorem. Delete the field-wide negative claim. The narrower sentence at the end of §11, about not finding a prior proof of **this trivial-stabiliser theorem at these three parameters**, is the relevant novelty claim.

5. **MINOR — the abstract's parameter inventory needs its own qualifier.** It says “the parameters not excluded by earlier results are \(x\in\{18,21,24,25\}\) up to complements, and examples are known only for \(x=25\).” As a statement about *all* classes this omits the known trivial parameters. Start that sentence “For **non-trivial** classes …”. This is a different sentence from the corrected order-5/7 assertion.

6. **MINOR — supporting sections and table references are missing or misdirected in the supplied source.** §§3, 7.5 and 8 refer to “§10.3,” “Appendix 10.3” and “Appendix 10.2”; §10 has neither numbered subsection. In particular, a reader following the reference for the independent implementation does not reach its method or results. §4 also says “Table tab:relax,” and §3 refers to “Conditions (b) and (c)” after a list numbered 1–3. Restore the verification subsections or point to specific archive paths, and check the rendered cross-references.

7. **NITs with definite fixes.** §3 says “all twelve rows,” but Table 3.1 has **thirteen** subgroup rows including order 25; twelve have prime order. Its sentence assigning the order-2/3 verdicts to “Sections 5 and 6” should include §7 for the \(x=24\) homology. In Lemma 2.2, “leading coefficient \(F(v)\)” should be “coefficient of \(\lambda^6\),” since \(F(v)\) can vanish. In Proposition 7.5, precede “So \(H\) has a unique involution” by disposing of \(|H|\le2\); the trivial group has none.

I would send the paper out once the two inconsistent mathematical/verification statements are corrected and the referee can actually replay the last exclusion against a precise table-and-seed specification. Another sampled \(x=25\) success or another Lean build would not address that remaining weakness.