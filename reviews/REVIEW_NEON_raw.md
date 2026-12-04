### Summary Table of Findings

| # | Location | Severity | What is wrong or unjustified | Why (the precise gap or counterexample) | Suggested fix |
|---|---|---|---|---|---|
| 1 | Section 7.6, Proposition 7.5 | MINOR | Notational clash: the symbol $H$ is used simultaneously for the stabiliser subgroup and for a matrix lift of the central involution $h$. | The proof writes "the stabiliser $H$ is a $2$-group", then "Lifts satisfy $KH=\lambda HK$" and "$G^2=cH$", and then "So $H$ has a unique involution $h$". While the meaning is clear from context, overloading $H$ in the same paragraph is confusing. | Use a distinct symbol (e.g., $\tilde{h}$ or $M_h$) for the matrix lift of $h$ in $\GL(4,7)$. |
| 2 | Section 9 (Concluding remarks) | MINOR | The claim that the $p$-rank of the point–line incidence matrix of $\PG(3,p)$ equals $(p^4-1)/(p-1)-\binom{p+2}{3}$ is stated only as checked for $p<200$ and "expected to hold for all primes $p$". | For prime $q=p$, Hamada's formula \cite{H68} (and the polynomial/code-theoretic description in \cite[Ch.~5]{AK92}) evaluates in closed form for *all* primes $p$ to $(p^4-1)/(p-1)-\binom{p+2}{3}$; it is a known theorem rather than an open expectation. | Replace the empirical $p<200$ expectation with the closed-form evaluation of Hamada's formula (or a direct citation to \cite{H68,AK92}). |
| 3 | Title block (date) | NIT | The date is given as "3 December 2026 (revised)". | Likely a typo for 2025 (or a placeholder date). | Correct the date. |

---

### Verification of Specific Checklist Items

1. **Identities (I1)–(I5) (§2.1):** All five identities are correct. In particular, the algebra for (I4) and its constant $K(x,\chi) = rS_2 + S^2/r + 2\chi S - r\chi$, the derivation of (I5) via $\sum_{\pi\ni P} k_\pi^2 = n_P^2 + 7n_P$, and the congruence of all $n_P$ (and all $m_\pi$) modulo $8$ from (I2) are all exact.
2. **Lemma 2.1 (point-weight model):** Correct. Note that $w_P = (n_P-x)/56$ does not need to be an integer for $\chi_\cL$ to lie in the rational/real row space of the incidence matrix, and $\sum_{P'} w_{P'} = (456x - 400x)/56 = x$ reconstructs $n_P = |\cL \cap \st(P)|$ and $|\cL| = 57x$ exactly.
3. **Lemma 2.2 (sextic forms):** Correct. The vanishing of $\sum_{P\in\ell} F(P)$ over $\F_7$, the injectivity on $\PG(3,7)$ (degree $<7$ in each variable), and the dimension count $\binom{9}{3} = 84 = 400 - 316$ are all sound.
4. **Section 2.4 (prime-order collineations):** Correct. Lifting to $\GL(4,7)$ of the same order is valid for $p\in\{5,7,19\}$ since $\gcd(p,6)=1$; the conjugacy classes and Jordan types for $p\in\{2,3,5,7,19\}$ are complete.
5. **Section 3 (orbit model):** Complete and sound. The divisibility $57x \equiv f \pmod p$ correctly rules out $x\in\{18,21,24\}$ for $p=5$ ($f=0$) and $x\in\{18,24,25\}$ for $p=7$, type $(4)$ ($f\in\{0,1\}$). Theorem 1.2 follows from Table 3.1 and the cited non-existence results for $3\le x\le 17$.
6. **Section 4 (relaxations):** Every relaxation is a valid consequence of (I1)–(I5). In §4.2, $D = (x-s-t)/8$ is an integer by (I2), \eqref{eq:planar} is exact, and the count of the 6 lines in $\pen(Q,\langle E,r\rangle)\setminus\{EQ,r\}$ is exact. Lemma 4.1 (both $p=2$ and $p=3$) and Lemma 4.2 (plane check, all equations in (c)) are completely correct.
7. **Section 5 (order 3):** Sound. The normaliser action $\PGL(2,7)\times C_2$ on the $18$ fixed lines of type $(2,1,1)$ justifies reducing to the $804$ orbit representatives, and infeasibility of the planar model for every admissible $(s,t)$ excludes the class.
8. **Section 6 (order 2):** Lemma 6.1 is correct. The count of $400 = 10 \times 10 \times 4$ cases for type $(2,2)$ is exact ($\PGL(2,7)$ has $10$ orbits on subsets of $\PG(1,7)$). The $32$-variable grid model and the exclusion of $(57,57)$ for $x=18$ (via subtracting a point-star to get $x=17$) are both valid.
9. **Section 7 (involution homology for $x=24$):** Lemma 7.1 (both directions, and the dual pair $(30,26)$), Definition 7.2, Lemma 7.3 (symmetry reductions), the triangle/free-coordinate counts ($0, 3, 10$ for $A_2, A_4, A_6$ and $36$ lines), and the exhaustiveness of §7.4 all hold. Theorem 7.4 and Theorem 1.1 follow.
10. **Proposition 7.5:** The group-theoretic argument is completely sound (modulo the minor notation clash noted in Finding #1).
11. **Section 8:** Honest and accurate about what relies on CP-SAT, SCIP, and the C forms search, and what has been independently re-implemented.

---

### Final Assessment

**(a) Verdict:** **No mathematical error found** (no blockers and no major errors; only two minor points and one date typo).

**(b) Three most important things to fix before publication:**
1. Resolve the notation clash for $H$ in the proof of Proposition 7.5 (Finding #1).
2. Update Section 9 to reflect that the $p$-rank formula $(p^4-1)/(p-1)-\binom{p+2}{3}$ for $\PG(3,p)$ holds for all primes $p$ by Hamada's formula, rather than stating it as an expectation from $p<200$ (Finding #2).
3. Fix the date typo ("3 December 2026") and, if feasible before final submission, add the independently checkable certificates (e.g., VIPR/exact SCIP) for the small CP-SAT models mentioned in Section 8 to further strengthen the computer-assisted side.

**(c) Statements already in the literature:**
- The $p$-rank of the point–line incidence matrix of $\PG(3,p)$ being $(p^4-1)/(p-1)-\binom{p+2}{3}$ (and the kernel being spanned by homogeneous polynomials of degree $p-1$) is a classical consequence of Hamada's formula (N. Hamada, *J. Sci. Hiroshima Univ. Ser. A-I Math.* 32 (1968), 381–396; see also E. F. Assmus, Jr. and J. D. Key, *Designs and their Codes*, Cambridge Univ. Press, 1992, Chapter 5).
- The identities (I1)–(I4) are already properly attributed in the text to Penttila (1991), Gavrilyuk–Metsch (2014), and Gavrilyuk–Mogilnykh (2014) / Gavrilyuk–Matkin (2018).

**(d) Assessment of the computer-assisted parts:**
- **Theorem 1.2(3) (order 5):** Purely theoretical (divisibility); no computation required.
- **Theorem 1.2(1) and (2) (orders 19 and 7):** Depend on the orbit models in Table 3.1 (except the "div" entries for type $(4)$). Because every such entry was confirmed by a second model and an independent third implementation (Appendix B), the risk of an implementation bug here is very low.
- **Theorem 1.1 (orders 2 and 3):** Depends on CP-SAT for Stage 1, the planar model (order 3 type $(2,1,1)$), type counting (homologies), the grid model (order 2 type $(2,2)$), and the case split in §7.1 (also checked with SCIP), as well as the C programs for the plane check (cross-checked against CP-SAT on 1176 configurations and against the local tables $\Phi$) and the forms search in §7.4 (tested for soundness and completeness on $x=25$). An undetected bug in the C forms search or in the CP-SAT/SCIP case-split models would break Theorem 7.4 and thus Theorem 1.1 for $x=24$ (though Proposition 7.5 would still give $|\mathrm{Stab}(\cL)| \le 2$). An undetected bug in the order-2/3 relaxation scripts would break Theorem 1.1 for the corresponding parameter(s). The paper's logic closes cleanly without additional assumptions, provided these computations are correct.