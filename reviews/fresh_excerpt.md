# Cameron–Liebler line classes in PG(3,7) with parameter 18, 21 or 24 have trivial stabiliser

*Final version, 2026-12-03. The Lean 4 development accompanying this paper is pinned at commit
`63dea16` (Lean 4.33.1, Mathlib `0df444a360`); it formalises the counting core, the identities, the
mod-7 form counts and the prime-order reduction, not the computer-assisted searches. The
verification record is `VERIFICATION.md`, the statement-by-statement accounting is
`STATEMENT_SHEET.md` and the computational archive is the supplementary material
`cl7-supplement.zip`. Publication of the repository and of the archive is pending.*

## Abstract

A Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with parameter $x$ is a set of lines that meets
every line spread in exactly $x$ lines. For non-trivial classes at $q=7$ the parameters not excluded by earlier results are
$x\in\{18,21,24,25\}$ up to complements, and examples are known only for $x=25$. We prove, with
computer assistance, that a Cameron–Liebler line class of $\mathrm{PG}(3,7)$ with parameter 18, 21 or
24 (or 32, 29, 26) has trivial stabiliser in $\mathrm{PGL}(4,7)$, so no such class can be found by
prescribing a group of collineations. We also show that only the trivial classes admit a collineation
of order 19, and that a non-trivial class fixed by a collineation of order 5 or 7 has $x=25$. The
proof runs over the conjugacy classes of elements of prime order, using exact orbit and point-weight
models and, for elements with many fixed lines, a family of relaxations derived from local counting
identities. The last case, an involution homology for $x=24$, is settled by an exact reformulation:
modulo 7 the point counts of a class are the values of a sextic form, so a class fixed by the homology
is a triple of ternary forms over $\mathbb{F}_7$ whose restrictions to the lines of the axis lie in a
table that we compute exhaustively. A Lean 4 development formalises the counting core and the
prime-order reduction; the searches are not formalised.

## 1. Introduction

### 1.1 The theorems

Let $q$ be a prime power. A set $\mathcal{L}$ of lines of $\mathrm{PG}(3,q)$ is a *Cameron--Liebler line class* with parameter $x$ if $|\mathcal{L}\cap\mathcal S|=x$ for every line spread $\mathcal S$ [CL82, P91]. Equivalently, the characteristic vector $\chi_{\mathcal{L}}$ lies in the row space of the point--line incidence matrix, and then $|\mathcal{L}|=x(q^2+q+1)$. Another equivalent condition [P91] is that every line $\ell$ meets exactly $$
(q+1)x+(q^2-1)\chi_{\mathcal{L}}(\ell)$$ lines of $\mathcal{L}\setminus\{\ell\}$. The complement of a class with parameter $x$ is a class with parameter $q^2+1-x$, and the image of a class under a duality of $\mathrm{PG}(3,q)$ is a class with the same parameter. The classes with $x\in\{0,1,2\}$ and their complements are called *trivial*: the empty set, the lines through a point or in a plane, and the union of a point-star and a plane-pencil with the point off the plane. In the language of association schemes these are the Boolean degree-$1$ functions on the Grassmann graph $J_q(4,2)$; see Ihringer's survey [I24].

Non-trivial examples exist: the Bruen--Drudge family with $x=(q^2+1)/2$ for odd $q$ [BD99], further families with the same parameter [CP19, GMP18], families with $x=(q^2-1)/2$ for $q\equiv5,9\pmod{12}$ [DDMR16, FMX15], first found by computer [R13], and $x=(q+1)^2/3$ for $q\equiv2\pmod 3$ [FMRXZ21]. On the non-existence side, Metsch showed that there are none with $2<x<q\sqrt[3]{q/2}-\tfrac23q$ [M14], and Gavrilyuk and Metsch proved the *modular equality* $$
\binom{x}{2}+n(n-x)\equiv 0 \pmod{q+1},$$ where $n$ is the number of lines of $\mathcal{L}$ through any point, or in any plane [GM14]. The classes are classified for $q\le5$: by Drudge for $q=3$ [D99], by Govaerts and Penttila [GP05] and Gavrilyuk and Mogilnykh [GMo14] for $q=4$, and by Gavrilyuk and Matkin [GM18] for $q=5$. For $q=7$, Metsch's bound excludes $3\le x\le5$, and (2) then leaves $x\in\{8,9,10,13,16,17,18,21,24,25\}$ for $3\le x\le25$ (it excludes $6,7,11,12,14,15,19,20,
22,23$). Gavrilyuk and Matkin [GM18 Section 5] excluded $8,9,10,13,16,17$ and called $x=18$ the smallest open case; their method could not decide $x=21,24,25$. So the parameters not excluded by these results are $$x\in\{18,21,24,25\}\quad(\text{and the complements } 32,29,26).$$ For $x=25$ existence is settled and only the classification is open, several examples being known: the Bruen--Drudge class, the classes of Cossidente and Pavese and of Gavrilyuk, Matkin and Penttila, and a class found by computer [CP19 Remark 3.16].

The known examples have large automorphism groups, and computer searches for new classes typically assume one. We show that for the open parameters other than $25$ such an assumption cannot succeed for a group of collineations. Since $q=7$ is prime, the collineation group of $\mathrm{PG}(3,7)$ is $\mathrm{PG}L(4,7)$, of order $7^6\cdot48\cdot342\cdot2400=2^{10}\cdot3^4\cdot5^2\cdot7^6\cdot19$. A class has a non-trivial stabiliser if and only if it is fixed by a collineation of prime order $p\in\{2,3,5,7,19\}$. Whether $\mathcal{L}$ is fixed by $g$ depends only on $\langle g\rangle$, so it suffices to consider one subgroup from each conjugacy class of subgroups of prime order.

**Theorem 1.1.** Let $\mathcal{L}$ be a Cameron--Liebler line class of $\mathrm{PG}(3,7)$ with parameter $x\in\{18,21,24\}$ (or $32,29,26$). Then the stabiliser of $\mathcal{L}$ in $\mathrm{PG}L(4,7)$ is trivial.

**Theorem 1.2.**

1.  The only Cameron--Liebler line classes of $\mathrm{PG}(3,7)$ fixed by a collineation of order $19$ are the trivial ones.

2.  A non-trivial Cameron--Liebler line class of $\mathrm{PG}(3,7)$ fixed by a collineation $g$ of order $7$ has $x=25$, and $g$ has Jordan type $(3,1)$.

3.  A non-trivial Cameron--Liebler line class of $\mathrm{PG}(3,7)$ fixed by a collineation of order $5$ has $x=25$.

Both theorems are computer-assisted. For complements nothing new has to be checked, since a class and its complement have the same stabiliser.

Two consequences are worth stating. First, the constructions of Rodgers [R13] take unions of orbits of a cyclic group of order $q^2+q+1$. For $q=7$ this group has order $57=3\cdot19$, so by Theorem 1.2(1) the construction gives only trivial classes, whatever the parameter. (The construction of Feng, Momihara, Rodgers, Xiang and Zou [FMRXZ21] needs $q\equiv2\pmod3$ and so produces nothing at $q=7$; it is cited here only as part of the existence picture.) Second, the hardest single case is an involution homology for $x=24$ (Section 7). Without it, the other sections already show that the stabiliser of a class with $x=24$ has order at most $2$ (Proposition 7.5); so the computation of Section 7 is exactly what is needed to remove the last possible symmetry.

### 1.2 What is formalised in Lean

An accompanying Lean 4 development (`lean/`, 6 modules, 502 lines, 22 declarations, pinned at
`63dea16`) formalises the part of the argument that is combinatorial rather than computational: the
spread count and the class size (§2.2), the sufficiency half of the point-weight criterion of
Lemma 2.1, the arithmetic core of the mod-8 congruence (I2), the algebraic cores of the star
identity (I5) and of the pattern identity (I4), the sextic and ternary monomial counts, the sums of
powers over $\mathbb{F}_7$, the arithmetic steps of the divisibility arguments of §3, and the
group-theoretic step that turns "no element of prime order $2,3,5,7,19$ fixes the class" into
"the stabiliser is trivial". The statements are proved for an abstract incidence structure carrying
the numerical data of $\mathrm{PG}(3,7)$; the structure itself is not constructed, so the
formalisation does not assert that $\mathrm{PG}(3,7)$ exists. `STATEMENT_SHEET.md` records, for every
numbered statement of this paper, whether the tree carries it in full, in a narrower form, or not at
all. Nothing in the Lean tree formalises the orbit models, the relaxations, the local tables or the
forms search, and no theorem of this paper is claimed to be formalised in full.

The main declarations are `CL7/Count.lean:18` (spread count), `CL7/Count.lean:35` (class size),
`CL7/Count.lean:109` (the point-weight criterion of Lemma 2.1), `CL7/Identities.lean:40` (the mod-8
congruence of (I2)), `CL7/Identities.lean:52` (the star identity), `CL7/Identities.lean:72` (the
additive-pattern algebra behind (I4)), `CL7/Forms.lean:12` (84 sextics), `CL7/Forms.lean:35` and
`CL7/Forms.lean:40` (the power sums over $\mathbb{F}_7$), `CL7/Modular.lean:13` (the fixed-line
congruence), `CL7/Modular.lean:18` (order 5) and `CL7/Main.lean:24` (the prime-order reduction).

### 1.3 What is not claimed

The paper does not prove that classes with $x\in\{18,21,24\}$ fail to exist; it proves that any such class would have trivial collineation stabiliser. It does not classify the classes with $x=25$, and it does not produce certificates for the infeasibility claims of §§5–7 (see §8 and §10).

Section 2 collects the identities used throughout, a complete point-weight formulation and a description of the point counts modulo $7$ by sextic forms. Section 3 handles elements of order $5$, $7$ and $19$ with a complete orbit model. Elements of order $2$ and $3$ fix many lines, and Section 4 describes the relaxations used for them; Sections 5 and 6 apply them. Section 7 settles the last case, an involution homology for $x=24$, by an exact reformulation in terms of three ternary forms over $\mathbb{F}_7$. Section 8 discusses what the results rely on. The appendix lists the checks against known classes, the independent re-implementations, and computational details. All programs, logs and intermediate data are in the supplementary material, which also contains a table linking every claim to the program and log that support it.



[§§2–7 unchanged from the version you have not seen: they are the mathematics. This review is of the revised framing, verification and prior-art sections.]

## 8. What the results rely on

Apart from the lemmas proved here and the identities (I1)--(I5), the proof relies on the correctness of the programs and of the solvers. Every infeasibility was obtained with the case data imposed as hard constraints (solving with CP-SAT assumptions sometimes returned "infeasible" exactly at the time limit, so we do not use it), and most were confirmed by a second model or a second solver seed, as stated. Each program was first tested on cases with known solutions (§10).

The steps that carry Theorem 1.1 for $x=24$ are:

1.  the orbit models for orders $5$, $7$ and $19$ (Section 3), which are small, were confirmed by a second model, and were reproduced by an independently written third implementation (§10);

2.  the relaxations for elements of orders $2$ and $3$ (Sections 4--6), whose derivations are given in Section 4 and Lemmas 4.1, 4.2 and 6.1;

3.  the type-counting verdicts for involution homologies, the case split of §7 (two CP-SAT seeds and SCIP), and the forms search of §7 (a C program, tested for soundness and for coverage of a sample of known positive instances at $x=25$, §7.5).

Theorem 1.1 is therefore conditional on the correctness of the programs and of the solver runs listed above: the mathematical argument closes, but the paper contains no certificate that the infeasibility verdicts are correct, and a wrong verdict in any of the three steps would open the corresponding parameter.

We have not produced independently checkable infeasibility certificates for (ii) and (iii). The case-split subcases and the type-counting programs solve in seconds, so certificates (for example from exact SCIP with VIPR proof logging, after linearising the pair-counting constraints) are within reach and would remove the dependence on CP-SAT for these steps; an independent re-implementation of the forms search would do the same for the last step. (A direct integer-programming formulation of Lemma 7.1, without local tables, is not a substitute: CP-SAT did not recover the known classes with $x=25$ from it in $15$ minutes.) Proposition 7.5 shows that only (iii) is needed to pass from $|\mathrm{Stab}|\le2$ to a trivial stabiliser for $x=24$.

## 9. Concluding remarks

For $q=7$ it remains open whether classes with $x\in\{18,21,24\}$ exist; Theorem 1.1 says that any such class has trivial collineation stabiliser, so it cannot be found by prescribing a non-identity group of collineations. For $x=25$ the classes fixed by a unipotent element of type $(3,1)$ that our enumeration found are all known ones, but no classification is claimed. The forms description of §7 extends to classes fixed by a homology in $\mathrm{PG}(3,p)$ for other primes $p$: forms of degree $p-1$ always lie in the left kernel of the incidence matrix modulo $p$ (by the argument of Lemma 2.2), and the line conditions split over the planes through the centre. For prime fields the kernel is *exactly* that space, for every prime and not only for $p<200$:

**Proposition 9.1.** Let $p$ be a prime. The left kernel over $\mathbb{F}_p$ of the point--line incidence matrix of $\mathrm{PG}(3,p)$ is the space of forms of degree $p-1$ in four variables; its dimension is $\binom{p+2}{3}$, and the rank is $(p^4-1)/(p-1)-\binom{p+2}{3}$.

*Proof.* A kernel function on the points extends to a scalar-invariant function $f$ on $\mathbb{F}_p^4$ with $f(0)=0$, and is represented by its unique polynomial with individual degrees at most $p-1$. For a line spanned by independent $u,v$ the kernel condition reads $f(v)+\sum_{a\in\mathbb{F}_p}f(u+av)=0$, that is $\sum_a f(u+av)=-f(v)$; for dependent $u,v$ it follows from scalar invariance and $f(0)=0$.

Suppose a monomial $X^e$ of nonzero coefficient has $|e|>p-1$, and choose $b\le e$ with $|b|=p-1$. In $\sum_a f(u+av)$ the coefficient of $u^{e-b}v^b$ is $c_e\bigl(\prod_i\binom{e_i}{b_i}\bigr)\sum_a a^{|b|}=-c_e\prod_i\binom{e_i}{b_i}$, where $c_e\ne0$ is the coefficient of $X^e$, since $|b|=p-1$ and $\sum_{a\in\mathbb{F}_p}a^{p-1}=-1$; it is nonzero because $e_i\le p-1$ makes each binomial coefficient nonzero mod $p$, and no other monomial contributes to this coefficient. But $-f(v)$ does not involve $u$, while $u^{e-b}v^b$ has positive $u$-degree because $|e|>|b|$ and $b\le e$. This is a contradiction, so every monomial has degree at most $p-1$. Scalar invariance then forces the degree to be $0$ or $p-1$, and the constant term vanishes with $f(0)$.

Conversely, every form of degree $p-1$ lies in the kernel by the line-sum argument of Lemma 2.2. So the kernel is the space of forms of degree $p-1$, of dimension $\binom{p-1+3}{3}=\binom{p+2}{3}$, and the rank is the number of points minus that dimension. □

For $p=7$ this gives the rank $316$ and the $84$ sextics of Lemma 2.2; a direct computation of the rank agrees for $p=3,5,7$, and the evaluation of Hamada's formula [H68] agrees for every prime $p<200$ (supplementary `independent/hamada.py`).

What does *not* extend automatically is the exact integer encoding of §7. At $q=7$ the seven admissible values of $n_P$ are distinct modulo $7$, so the residue $r$ determines $n$; for general $p$ two admissible counts can differ by $p(p+1)$ and agree modulo $p$ and modulo $p+1$ — a point-star has counts $1$ and $p^2+p+1$ — so a general forms description needs lift variables and is not the exact reformulation that Lemma 7.1 gives at $q=7$.

For $x=18$, Gavrilyuk and Matkin [GM18 Section 5] found that their system of pattern equations has only five non-negative integer solutions. Combining these patterns with the local methods of this paper (the profile tables, the plane check, and the forms description) is a natural next step towards deciding whether a class with $x=18$ exists.

#

## 10. Verification

The Lean development and the computational archive were checked on two machines: `jack` (x86_64,
32 cores, Lean 4.33.1 at Mathlib `0df444a360`) and `john` (arm64 macOS, the same versions). The pin
is commit `63dea16` of the development; every number below was produced at that pin or by the
supplementary scripts as shipped.

| check | result |
|---|---|
| build | `lake build` exit 0, 8 713 jobs, on both machines, from a clean copy |
| declarations | 22 headline declarations; each reports `[propext, Classical.choice, Quot.sound]` or a subset, and nothing else |
| forbidden constructs | no `sorry`, `admit` or `native_decide` anywhere in the library |
| tamper | 5 planted defects (a false arithmetic identity, a wrong monomial count, a theorem applied without its hypothesis, the point-weight criterion with the line condition faked, a false consequence of the $\mathbb{F}_7$ power sum) — all 5 rejected by the kernel |
| size | 6 modules and a root file, 502 lines |
| gate script | `./gate.sh` prints `PASS (22 declarations, standard axioms only, 5/5 tampered)` on both machines |
| supplement: rank (Lemma 2.2) | `rank 316 left kernel 84` — reproduced |
| supplement: case split (§7.1) | the eight subcases all `INFEASIBLE` — reproduced, 1–2 s each |
| supplement: forms tables (§7.5) | all 57 restrictions of the Bruen–Drudge class at $(21,28)$, and of the two classes at $(28,21)$, lie in the tables — reproduced (`57/57` three times) |
| supplement: forced search (§7.5) | the forced run returns 6 classes, each verified on all 2850 lines as a Cameron–Liebler class with parameter 25 and $|L|=1425$ (in the forms convention of §7.1 the $r$-sums are 21 or 28 for this pair, i.e. point-count sums 200 or 256) — reproduced |
| not re-run here | the 20 + 3 seeds of the $x=24$ search (about 2 CPU hours), the construction of the full local tables (about 15 minutes), the orbit-list enumeration (about 1 hour), the type-counting and planar-model sweeps, and the grid model. `pynauty` was unavailable on the re-run machine, so nothing that needs it was reproduced |

Two things the table does not show. First, the Lean tree proves the statements of §1.2 for an
abstract incidence structure with the numerical data of $\mathrm{PG}(3,7)$; it does not construct
$\mathrm{PG}(3,7)$ and does not touch the computer-assisted part. Second, the supplement's own
`SHA256SUMS` verifies the archive as shipped, and the claims table `CLAIMS.md` links every claim of
the paper to the program and the log that support it; the checks above re-ran a subset of those
programs, not all of them.

**What is formalised, statement by statement.** `STATEMENT_SHEET.md` gives one row per numbered
statement of this paper: *full* for the counting core and the divisibility/group-theory steps,
*narrower* for the identities that are formalised as algebra on the abstract data (the pattern
identity as the additive-matrix identity, the star identity from its two moments), and *none* for
Theorems 1.1 and 1.2, Lemma 2.2, Lemmas 4.1–4.2, 6.1, 7.1, 7.3, Theorem 7.4, Proposition 7.5 and
Proposition 9.1.

**Review.** The paper was read by three independent models for correctness — one with a long
token budget and a request for full derivations, one at low reasoning effort, one at a short
budget — and every finding was dispositioned in `REVIEW_TRIAGE.md`. No finding identified a
mathematical error in a proof; the changes made in response are scope and precision fixes (§1.1,
§2.4, §3, §4.3, §6, §7.3–7.5, §9) and the added §4.4. A second round by a fresh reader and by one
of the first three, each with its own report, is recorded there too. The review is a check on the
prose; it is not a verification of the programs.

## 11. Prior art

Searched on 3 December 2026, before any Lean file was written: the arXiv API (`abs:"Cameron-Liebler"`,
33 records, all read by title and the relevant ones by abstract; plus four targeted queries on
`PG(3,7)`, `q = 7`, `stabiliser` and `rigid`), zbMATH Open (`Cameron-Liebler`, 51 records, all
listed), OpenAlex (`title.search:"Cameron-Liebler"`, 2023–2026, 6 records), hexagonmath.org
(`Cameron-Liebler`, 0 works), GitHub code search in all languages (54 hits, all bibliographies or
data files) and with `language:Lean` (0 hits), `language:Isabelle` (0 hits), the atlas-lean
`WantedExt` tree (4 918 wanted statements, none on line classes), Mathlib at the pin (no projective
line-class theory) and the formal-conjectures and compfiles collections (no Cameron–Liebler item).

What exists: the Cameron–Liebler equivalence and the line-meeting condition (Cameron–Liebler 1982;
Penttila 1991), the modular equality (Gavrilyuk–Metsch 2014), Metsch's bound (2014), the pattern
relations (Gavrilyuk–Mogilnykh 2014; restated by Gavrilyuk–Matkin 2018), the classifications for
$q\le5$ (Drudge 1999; Govaerts–Penttila 2005 and Gavrilyuk–Mogilnykh 2014; Gavrilyuk–Matkin 2018),
the existence families (Bruen–Drudge 1999; Rodgers 2013; Feng–Momihara–Xiang 2015;
De Beule–Demeyer–Metsch–Rodgers 2016; Cossidente–Pavese 2019; Feng et al. 2021), and the reduction
of $q=7$ to $x\in\{18,21,24,25\}$ with the five $x=18$ patterns (Gavrilyuk–Matkin 2018, §5).

What does not exist, as far as these searches reach: any *rigidity* result — any proof that a
Cameron–Liebler class has trivial stabiliser, or that a given parameter forces one — at any $q$; any
exclusion at $q=7$ beyond the parameter list above; and any formalisation of Cameron–Liebler classes
in Lean, Coq, Isabelle, HOL Light or Mizar. Statements about the stabilisers of *specific constructed*
classes do exist, and are cited here (§3, §7.5); the negative claim is about rigidity, not about
stabilisers in general. The identification of the mod-$p$ kernel with the forms of degree
$p-1$ (Proposition 9.1) is the classical generalized-Reed–Muller description of the projective
geometry codes over prime fields (Delsarte; Assmus–Key, Ch. 5), stated here because the paper uses
it; the paper claims no priority for it. The pattern identity (I4) is a repackaging of the cited
Gavrilyuk–Mogilnykh relations.

Coverage limits: journal-only venues were reached through zbMATH, OpenAlex and citations, not by
reading every 2025–2026 issue; Google Scholar was not queried directly; theses (Mannaert 2025,
Rodgers) were not downloaded; no competitor tree existed to compile. To our knowledge this is the
first proof that a Cameron–Liebler class of $\mathrm{PG}(3,7)$ with parameter 18, 21 or 24 has
trivial stabiliser; we claim no priority over the mathematics of the tools it uses.

## 12. What is not claimed

- **Existence.** The paper does not decide whether a class with $x\in\{18,21,24\}$ exists. It proves that any such class would have trivial stabiliser, so it cannot be found by prescribing a group of collineations.
- **Classification at $x=25$.** The six classes found in §3 are the known ones; the enumeration did not finish and the list is not a classification.
- **Certificates.** No independently checkable infeasibility certificate is produced for the relaxations, the type counting, the case split or the forms search (§8). The verdicts rest on the programs and on the tests described in §10.
- **Formalisation.** The Lean development covers the counting core, the identities, the mod-7 counts, the divisibility steps and the prime-order reduction, and nothing else. No theorem of this paper is formalised in full; `STATEMENT_SHEET.md` says which parts are.
- **Dualities.** The theorems concern subgroups of $\mathrm{PGL}(4,7)$, i.e. groups of collineations. A group of correlations fixing the class is not tested, and the duality used in §6 to exchange $(s,t)$ is applied to the class, not to its stabiliser.
- **General $p$.** Proposition 9.1 is about the kernel; the exact integer encoding of §7 is specific to $q=7$, as explained after it.

## 13. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking
scripts, to run the prior-art searches, the numerical checks and the verification battery, and to
draft this paper. The research idea, the choice of problem and the direction of the work were the
author's, and the assistant worked under the author's direction throughout. The author reviewed the
paper, checked each numbered statement against its informal counterpart by hand, and takes
responsibility for all content. Every formalised statement is checked by the Lean kernel; where a
numbered result has no Lean formalisation, the paper says so in its verification section. In this
paper the counting lemmas of §2.2 and the divisibility and group-theory steps of §3 are
kernel-checked; Theorems 1.1 and 1.2, Lemma 2.2, the lemmas of §§4–7 and Proposition 9.1 have no
Lean counterpart and rest on the prose and on the computations described in §8 and §10.

## References

* E. F. Assmus, Jr., J. D. Key, *Designs and their Codes*, Cambridge Tracts in Mathematics 103, Cambridge University Press, 1992.
* S. Bolusani et al., *The SCIP Optimization Suite 9.0*, arXiv:2402.17702 (2024); version 10.0 was used.
* A. A. Bruen, K. Drudge, The construction of Cameron–Liebler line classes in PG(3,q), *Finite Fields Appl.* 5 (1999) 35–45.
* P. J. Cameron, R. A. Liebler, Tactical decompositions and orbits of projective groups, *Linear Algebra Appl.* 46 (1982) 91–102.
* A. Cossidente, F. Pavese, New Cameron–Liebler line classes with parameter (q²+1)/2, *J. Algebraic Combin.* 49 (2019) 193–208; arXiv:1707.01878.
* J. De Beule, J. Demeyer, K. Metsch, M. Rodgers, A new family of tight sets in Q⁺(5,q), *Des. Codes Cryptogr.* 78 (2016) 655–678; arXiv:1409.5634.
* K. Drudge, On a conjecture of Cameron and Liebler, *European J. Combin.* 20 (1999) 263–269.
* T. Feng, K. Momihara, Q. Xiang, Cameron–Liebler line classes with parameter x = (q²−1)/2, *J. Combin. Theory Ser. A* 133 (2015) 307–338.
* T. Feng, K. Momihara, M. Rodgers, Q. Xiang, H. Zou, Cameron–Liebler line classes with parameter x = (q+1)²/3, *Adv. Math.* 385 (2021) 107780; arXiv:2006.14206.
* A. L. Gavrilyuk, K. Metsch, A modular equality for Cameron–Liebler line classes, *J. Combin. Theory Ser. A* 127 (2014) 224–242.
* A. L. Gavrilyuk, I. Matkin, Cameron–Liebler line classes in PG(3,5), *J. Combin. Des.* 26 (2018); doi:10.1002/jcd.21625; arXiv:1803.10442.
* A. L. Gavrilyuk, I. Yu. Mogilnykh, Cameron–Liebler line classes in PG(n,4), *Des. Codes Cryptogr.* 73 (2014) 969–982.
* A. L. Gavrilyuk, I. Matkin, T. Penttila, Derivation of Cameron–Liebler line classes, *Des. Codes Cryptogr.* 86 (2018) 231–236.
* P. Govaerts, T. Penttila, Cameron–Liebler line classes in PG(3,4), *Bull. Belg. Math. Soc. Simon Stevin* 12 (2005) 793–804.
* N. Hamada, The rank of the incidence matrix of points and d-flats in finite geometries, *J. Sci. Hiroshima Univ. Ser. A-I Math.* 32 (1968) 381–396.
* F. Ihringer, A survey of Cameron–Liebler sets and low degree Boolean functions in Grassmann graphs, arXiv:2411.16288.
* B. D. McKay, A. Piperno, Practical graph isomorphism, II, *J. Symbolic Comput.* 60 (2014) 94–112.
* K. Metsch, An improved bound on the existence of Cameron–Liebler line classes, *J. Combin. Theory Ser. A* 121 (2014) 89–93.
* T. Penttila, Cameron–Liebler line classes in PG(3,q), *Geom. Dedicata* 37 (1991) 245–252.
* L. Perron, F. Didier, CP-SAT, OR-Tools 9.15, Google, https://developers.google.com/optimization.
* M. Rodgers, Cameron–Liebler line classes, *Des. Codes Cryptogr.* 68 (2013) 33–37; arXiv:2006.16352.
