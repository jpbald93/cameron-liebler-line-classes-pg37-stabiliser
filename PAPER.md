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
(q+1)x+(q^2-1)\chi_{\mathcal{L}}(\ell)\qquad(1)$$ lines of $\mathcal{L}\setminus\{\ell\}$. The complement of a class with parameter $x$ is a class with parameter $q^2+1-x$, and the image of a class under a duality of $\mathrm{PG}(3,q)$ is a class with the same parameter. The classes with $x\in\{0,1,2\}$ and their complements are called *trivial*: the empty set, the lines through a point or in a plane, and the union of a point-star and a plane-pencil with the point off the plane. In the language of association schemes these are the Boolean degree-$1$ functions on the Grassmann graph $J_q(4,2)$; see Ihringer's survey [I24].

Non-trivial examples exist: the Bruen--Drudge family with $x=(q^2+1)/2$ for odd $q$ [BD99], further families with the same parameter [CP19, GMP18], families with $x=(q^2-1)/2$ for $q\equiv5,9\pmod{12}$ [DDMR16, FMX15], first found by computer [R13], and $x=(q+1)^2/3$ for $q\equiv2\pmod 3$ [FMRXZ21]. On the non-existence side, Metsch showed that there are none with $2<x<q\sqrt[3]{q/2}-\tfrac23q$ [M14], and Gavrilyuk and Metsch proved the *modular equality* $$
\binom{x}{2}+n(n-x)\equiv 0 \pmod{q+1},\qquad(2)$$ where $n$ is the number of lines of $\mathcal{L}$ through any point, or in any plane [GM14]. The classes are classified for $q\le5$: by Drudge for $q=3$ [D99], by Govaerts and Penttila [GP05] and Gavrilyuk and Mogilnykh [GMo14] for $q=4$, and by Gavrilyuk and Matkin [GM18] for $q=5$. For $q=7$, Metsch's bound excludes $3\le x\le5$, and (2) then leaves $x\in\{8,9,10,13,16,17,18,21,24,25\}$ for $3\le x\le25$ (it excludes $6,7,11,12,14,15,19,20,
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
`CL7/Count.lean:109` (the sufficiency half of the point-weight criterion of Lemma 2.1), `CL7/Identities.lean:40` (the mod-8
congruence of (I2)), `CL7/Identities.lean:52` (the star identity), `CL7/Identities.lean:72` (the
additive-pattern algebra behind (I4)), `CL7/Forms.lean:12` (84 sextics), `CL7/Forms.lean:35` and
`CL7/Forms.lean:40` (the power sums over $\mathbb{F}_7$), `CL7/Modular.lean:13` (the fixed-line
congruence), `CL7/Modular.lean:18` (order 5) and `CL7/Main.lean:24` (the prime-order reduction).

### 1.3 What is not claimed

The paper does not prove that classes with $x\in\{18,21,24\}$ fail to exist; it proves that any such class would have trivial collineation stabiliser. It does not classify the classes with $x=25$, and it does not produce certificates for the infeasibility claims of §§5–7 (see §8 and §10).

Section 2 collects the identities used throughout, a complete point-weight formulation and a description of the point counts modulo $7$ by sextic forms. Section 3 handles elements of order $5$, $7$ and $19$ with a complete orbit model. Elements of order $2$ and $3$ fix many lines, and Section 4 describes the relaxations used for them; Sections 5 and 6 apply them. Section 7 settles the last case, an involution homology for $x=24$, by an exact reformulation in terms of three ternary forms over $\mathbb{F}_7$. Section 8 discusses what the results rely on. Section 10 lists the checks against known classes, the independent re-implementations, and the computational details. All programs, logs and intermediate data are in the supplementary material, which also contains a table linking every claim to the program and log that support it.

## 2. Preliminaries

From now on $q=7$, unless said otherwise. $\mathrm{PG}(3,7)$ has $400$ points, $2850$ lines and $400$ planes; each line has $8$ points and lies in $8$ planes, and each point lies on $57$ lines. For a Cameron--Liebler class $\mathcal{L}$ with parameter $x$ we write $\chi=\chi_{\mathcal{L}}$, $n_P=|\mathcal{L}\cap\mathrm{star}(P)|$ for a point $P$ and $m_\pi$ for the number of lines of $\mathcal{L}$ in a plane $\pi$; for $P\in\pi$, $\mathrm{pencil}(P,\pi)$ is the set of the $8$ lines of $\pi$ through $P$. We write $[\,A\,]$ for the indicator of a statement $A$.

### 2.1 Identities

The following hold for every Cameron--Liebler class of $\mathrm{PG}(3,7)$.

1.   *Line equations.* $\sum_{P\in\ell}n_P=8x+56\chi(\ell)$ and $\sum_{\pi\supset\ell}m_\pi=8x+56\chi(\ell)$ for every line $\ell$. The first is (1) counted through the points of $\ell$; the second is the first for the dual class.

2.   *Pencil identity.* $n_P+m_\pi=x+8\,|\mathcal{L}\cap\mathrm{pencil}(P,\pi)|$ for every flag $P\in\pi$ (see [P91, GM14]). In particular all $n_P$ are congruent modulo $8$ (two points lie in a common plane), and so are all $m_\pi$.

3.   *Modular equality* (2) for every $n_P$ and every $m_\pi$ [GM14].

4.   *Pattern identity.* $\sum_{P\in\ell}n_P^2+\sum_{\pi\supset\ell}m_\pi^2=K(x,\chi(\ell))$, where, with $r=q+1=8$, $S=8x+56\chi$ and $S_2=x(q+x)$ if $\chi=0$, $S_2=q^3+q^2+(x-1)^2+q(x-1)$ if $\chi=1$, $$K(x,\chi)=rS_2+S^2/r+2\chi S-r\chi .$$ *Proof.* Let $P_1,\dots,P_8$ be the points of $\ell$, $\pi_1,\dots,\pi_8$ the planes through $\ell$, and $t_{ij}=|(\mathcal{L}\cap\mathrm{pencil}(P_i,\pi_j))\setminus\{\ell\}|$. Gavrilyuk and Mogilnykh [GMo14] proved (see [GM18 Result 2.2(b),(c)]) that $t_{ij}+t_{kl}=t_{il}+t_{kj}$ for all $i,j,k,l$ and $\sum_{i,j}t_{ij}^2=S_2$. By the first relation $t_{ij}=a_i+b_j$ for suitable numbers $a_i,b_j$. A line other than $\ell$ through $P_i$ lies in exactly one plane through $\ell$, so $n_{P_i}=R_i+\chi$ and $m_{\pi_j}=C_j+\chi$ with $R_i=\sum_jt_{ij}=ra_i+B$ and $C_j=\sum_it_{ij}=A+rb_j$, where $A=\sum a_i$, $B=\sum b_j$. Expanding, $\sum_iR_i^2+\sum_jC_j^2=r\sum_{i,j}t_{ij}^2+r(A+B)^2=rS_2+(S-r\chi)^2/r$, because $r(A+B)=\sum_{i,j}t_{ij}=S-r\chi$ by (I1). Adding $2\chi(\sum R_i+\sum C_j)+2r\chi=4\chi(S-r\chi)+2r\chi$ gives $K$. We also checked the identity on every line of every known class for $q=3,5,7$.

5.   *Star identity.* $\sum_{\pi\ni P}m_\pi^2=-7n_P^2+(448+14x)n_P+57x^2$, and dually. It follows from (I2) by counting ordered pairs of lines of $\mathcal{L}$ through $P$: $\sum_{\pi\ni P}|\mathcal{L}\cap\mathrm{pencil}(P,\pi)|^2=n_P^2+7n_P$.

### 2.2 The point-weight model

**Lemma 2.1.** A function $n$ on the points of $\mathrm{PG}(3,7)$ is of the form $n_P=|\mathcal{L}\cap\mathrm{star}(P)|$ for a Cameron--Liebler class $\mathcal{L}$ with parameter $x$ if and only if $\sum_{P\in\ell}n_P\in\{8x,8x+56\}$ for every line $\ell$ and $\sum_Pn_P=456x$. The class is then $\mathcal{L}=\{\ell:\sum_{P\in\ell}n_P=8x+56\}$.

*Proof.* Necessity is (I1) together with $\sum_Pn_P=8|\mathcal{L}|=456x$. Conversely, let $\mathcal{L}$ be as stated and $w=(n-x)/56$. Then $\chi_{\mathcal{L}}(\ell)=\sum_{P\in\ell}w_P$, so $\chi_{\mathcal{L}}$ is in the row space of the incidence matrix and $\mathcal{L}$ is a Cameron--Liebler class. Moreover $|\mathcal{L}\cap\mathrm{star}(P)|=\sum_{\ell\ni P}\sum_{P'\in\ell}w_{P'}=56w_P+\sum_{P'}w_{P'}=n_P-x+x=n_P$, and $|\mathcal{L}|=\frac18\sum_Pn_P=57x$. □

For a group $H$ fixing $\mathcal{L}$, $n$ is constant on $H$-orbits of points, so the model has one integer variable per point orbit (domain from (2), common residue modulo $8$) and one linear constraint per line orbit. It is *complete*: its solutions are exactly the $H$-invariant classes.

### 2.3 Sextic forms

**Lemma 2.2.** For every Cameron--Liebler class of $\mathrm{PG}(3,7)$ there is a quaternary form $F$ of degree $6$ over $\mathbb{F}_7$ with $n_P-x\equiv F(P)\pmod 7$ for all points $P$. (Since $\lambda^6=1$ for $\lambda\in\mathbb{F}_7^\times$, $F(P)$ is well defined.)

*Proof.* By (I1), $\sum_{P\in\ell}(n_P-x)=56\chi(\ell)\equiv0\pmod 7$ for every line, so $n-x$ lies in the left kernel of the incidence matrix modulo $7$. Every sextic form lies in this kernel: if $\ell$ is spanned by $u,v$, then $\sum_{P\in\ell}F(P)=F(v)+\sum_{\lambda\in\mathbb{F}_7}F(u+\lambda v)=F(v)-F(v)=0$, because $F(u+\lambda v)$ is a polynomial of degree at most $6$ in $\lambda$ whose coefficient of $\lambda^6$ is $F(v)$, and $\sum_\lambda\lambda^k$ is $0$ for $0\le k\le5$ and $-1$ for $k=6$. A non-zero sextic form does not vanish on all points: it would vanish on all of $\mathbb{F}_7^4$, and a polynomial of degree below $7$ in each variable that vanishes on $\mathbb{F}_7^4$ is zero. So the $84$ sextic monomials give an $84$-dimensional subspace of the kernel. By Hamada's formula [H68] (see also [AK92 Ch. 5]) the incidence matrix has rank $316$ over $\mathbb{F}_7$, which we also confirmed directly, so the kernel has dimension $400-316=84$ and consists of the sextic forms. □

### 2.4 Collineations of prime order

Lifting to $\mathrm{GL}(4,7)$ and rescaling (possible since $p$ is prime to $6$ for $p\in\{5,7,19\}$), an element of order $p\in\{5,7,19\}$ may be taken of order $p$ in $\mathrm{GL}(4,7)$.

-   $p=19$: $19$ divides $|\mathrm{PG}L(4,7)|$ exactly once, so all subgroups of order $19$ are conjugate; a representative is $\mathrm{diag}(s^{18},1)$ with $s$ a Singer cycle of $\mathrm{GL}(3,7)$.

-   $p=5$: $\Phi_5$ is irreducible over $\mathbb{F}_7$ ($7$ has order $4$ modulo $5$), so an element of order $5$ is conjugate to the companion matrix of $\Phi_5$; it fixes no point and no line.

-   $p=7$: the element is unipotent, of Jordan type $(2,1,1)$, $(2,2)$, $(3,1)$ or $(4)$.

-   $p=3$: as $\mathbb{F}_7$ contains a primitive cube root of unity $\omega$, the element is diagonalisable (a lift with $g^3$ a non-cube scalar would have an irreducible cubic minimal polynomial, impossible in dimension $4$), and, up to conjugation and scalars and up to the choice of generator (which does not change the subgroup), it is the *homology* $\mathrm{diag}(1,1,1,\omega)$, the element $\mathrm{diag}(1,1,\omega,\omega)$ of type $(2,2)$, or $\mathrm{diag}(1,1,\omega,\omega^2)$ of type $(2,1,1)$; the list is a list of subgroups of order $3$, not of elements up to conjugation.

-   $p=2$: if $g^2$ is a square scalar, $g$ is the *homology* $\mathrm{diag}(1,1,1,-1)$ or of type $(2,2)$, $\mathrm{diag}(1,1,-1,-1)$; otherwise $g^2=-1$ after rescaling ($-1$ is a non-square in $\mathbb{F}_7$), an $\mathbb{F}_{49}$-structure without fixed points.

A homology has a *centre* $C$ (the isolated fixed point) and an *axis* (the plane of fixed points); for $\mathrm{diag}(1,1,1,\varepsilon)$ these are $C=(0,0,0,1)$ and $\pi_0\colon x_3=0$.

## 3. The orbit model; orders 19, 7 and 5

Let $H=\langle g\rangle$. An $H$-invariant set of lines is a union of $H$-orbits on lines; let $y_O\in\{0,1\}$ record whether the orbit $O$ is chosen. We impose

1.  $\sum_O|O|\,y_O=57x$;

2.  for one representative of each point orbit and of each plane orbit, integer variables $n_P$, $m_\pi$ equal to the number of chosen lines through $P$, respectively in $\pi$, with domains restricted by (2);

3.  for one representative $\ell$ of each line orbit: $\sum_{P\in\ell}n_P=8x+56\,y_\ell$ and $\sum_{\pi\supset\ell}m_\pi=8x+56\,y_\ell$.

Conditions 2 and 3 give $\chi_{\mathcal{L}}=\sum_Pw_P\chi_{\mathrm{star}(P)}$ on lines with $w_P=(n_P-x)/56$, so the solutions are Cameron--Liebler classes, and every invariant class is a solution by (I1). The models were solved with the CP-SAT solver of OR-Tools [ortools]. Every solution reported was checked against (1) and by projecting $\chi_{\mathcal{L}}$ onto the row space of the incidence matrix. Equivalence of classes was decided with nauty [nauty], using the point--line incidence graph with the class coloured; since $q$ is prime, the automorphisms of this coloured graph that fix the point set are exactly the collineations fixing the class.

| subgroup $H$ | line orbits | fixed lines | $x=18$ | $x=21$ | $x=24$ | $x=25$ |
|:------------------------|----------:|----------:|:----------------|:-------------|:-------------|:--------------|
| order $19$ | 150 | 0 | none (0.1) | none (0.0) | none (0.2) | none (0.0) |
| order $5$ | 570 | 0 | none (div) | none (div) | none (div) | exists |
| order $25$ (Singer) | 114 | 0 | none (div) | none (div) | none (div) | BD, BD$^c$ |
| order $7$, type $(4)$ | 408 | 1 | none (div) | none (66) | none (div) | none (div) |
| order $7$, type $(3,1)$ | 414 | 8 | none (0.8) | none (0.3) | none (0.1) | exists |
| order $7$, type $(2,2)$ | 456 | 57 | none (0.0) | none (0.0) | none (0.4) | none (0.0) |
| order $7$, type $(2,1,1)$ | 498 | 106 | none (4.2) | none (0.4) | none (0.8) | none (0.4) |
| order $3$, homology | 1026 | 114 | none (§5) | --- | --- | --- |
| order $3$, type $(2,2)$ | 994 | 66 | none (§5) | --- | --- | --- |
| order $3$, type $(2,1,1)$ | 962 | 18 | none (§5) | --- | --- | --- |
| order $2$, $g^2=-1$ | 1450 | 50 | none (§6) | --- | --- | --- |
| order $2$, type $(2,2)$ | 1458 | 66 | none (§6) | --- | --- | --- |
| order $2$, homology | 1482 | 114 | none (§§6, 7) | --- | --- | --- |

: Table 3.1. Outcome per conjugacy class of subgroups. "none": no invariant class, as reported by the solver (seconds in brackets, on a two-core machine) or by divisibility ("div"). For orders $2$ and $3$ the model is not solved directly. The row of order $25$ is not needed for the theorems; it is a consistency check, and its generator lies in a subgroup of a Singer group, not in a Singer cycle. (Semiregularity of a generator of order $25$ follows from the order-5 row: a line orbit shorter than $25$ would have a stabiliser containing an element of order $5$, and no line is fixed by one.)

Table 3.1 gives the results. Every "none" entry for orders $5$, $7$, $19$ not marked "div" was confirmed by a second model: either the line formulation (1) with the domains of (2) on point and plane counts, or the model above with the pencil identities (I2) as extra constraints. A third, independently written implementation (which builds $\mathrm{PG}(3,7)$, the group elements and the models from scratch and imposes (1), the point and plane counts, and (I2) at every flag) reproduces the line-orbit and fixed-line counts of all thirteen rows (twelve of prime order, plus the order-25 row), and the orbit-model verdicts for orders $5$, $7$, $19$ and $25$ (§10). The verdicts for orders $2$ and $3$ in Table 3.1 come from the relaxations of Sections 5 and 6 (and, for the homology at $x=24$, from §7), not from the orbit model, and are not covered by that re-implementation.

*Divisibility.* If $H$ has prime order $p$ and fixes $f$ lines of $\mathcal{L}$, then $57x\equiv f\pmod p$. An element of order $5$ fixes no line, so $5\mid x$, which excludes $18,21,24$ (and $32,29,26$). The unipotent element of type $(4)$ fixes exactly one line, so $x\equiv0,1\pmod7$, which excludes $18$, $24$ and $25$.

*Proof of Theorem 1.2.* Up to complements it suffices to consider $0\le x\le25$ (the complement of a class with parameter $x$ has parameter $50-x$ and the same stabiliser). The classes with $x\in\{0,1,2\}$ are trivial. There is no class with $3\le x\le5$ by Metsch's bound [M14]; none with $x\in\{6,7,11,12,14,15,19,20,22,23\}$ by the modular equality (2) [GM14]; and none with $x\in\{8,9,10,13,16,17\}$ by [GM18 Section 5]. This leaves $x\in\{18,21,24,25\}$. The row for order $19$ excludes all four, which proves (1); the trivial classes with $x\in\{1,2\}$ are found under order $19$ as a check. Under order $7$ only type $(3,1)$ with $x=25$ is feasible, which proves (2). Part (3) is the divisibility argument for order $5$. □

*The case $x=25$ under type $(3,1)$.* Enumerating classes with $x=25$ fixed by a unipotent element of type $(3,1)$ for $40$ minutes produced $1895$ invariant classes. Up to collineation they fall into six classes:

| class | $\lvert\mathrm{Stab}\rvert$ | point characters (number of lines of $\mathcal{L}$ through a point) |
|:---------------------------------------------|-----------------:|:---------------------------------------------------------------------|
| Bruen--Drudge [BD99] | 117600 | $4^{50}\,28^{175}\,36^{175}$ |
| its complement | 117600 | $21^{175}\,29^{175}\,53^{50}$ |
| $\mathcal{L}''$ of [CP19 §2] | 2352 | $5^{49}\,21^{28}\,29^{175}\,37^{147}\,53^{1}$ |
| its complement | 2352 | $4^{1}\,20^{147}\,28^{175}\,36^{28}\,52^{49}$ |
| computer class of [CP19 Rem. 3.16] | 784 | $4^{1}\,12^{49}\,20^{98}\,28^{77}\,36^{126}\,44^{49}$ |
| its complement | 784 | $13^{49}\,21^{126}\,29^{77}\,37^{98}\,45^{49}\,53^{1}$ |

: Table 3.2. The six classes with $x=25$ found under type $(3,1)$, up to collineation.

The point characters agree with [CP19], and no class outside the known constructions appeared. The enumeration did not finish (the derived class $\mathcal{L}'''$ of [CP19 Thm. 3.9], whose stabiliser contains elements of this type, was not reached), so this list is not a classification. We call these six the *known classes* with $x=25$; they serve as test cases below.

## 4. Relaxations for elements with many fixed lines

For elements of order $2$ and $3$ the orbit model has $1000$--$1500$ variables and was not decided directly. We use the following relaxations. Each is valid for every class fixed by the element: every constraint follows from (I1)--(I5), as explained where the relaxation is introduced. Table 4.1 summarises them.

| relaxation | unknowns | constraints and their source | used for | validated on |
|:-----------------|:--------------------------|:--------------------------------------------|:------------------------|:------------------------------|
| orbit model (§3) | one Boolean per line orbit; counts per point and plane orbit | (I1), (I3); exact (Lemma 2.1) | orders $5,7,19$; stage 2 checks | known classes, $q=3,5,7$ |
| Stage 1 (§4.1) | fixed lines; counts | (I1)--(I3) at fixed objects, orbit sizes, optionally (I4), (I5) | order 3 type $(2,2)$; order 2 | classes with $x\le2$; known $x=25$ |
| planar model (§4.2) | $T$, $S$ on the $114$ points and lines of $\pi$ | (3) from (I2); flag counts; (I1), (I4) on lines $EQ$ and dually | order 3 type $(2,1,1)$; homologies | $64$ automorphisms of known classes |
| type counting (§4.3) | numbers of axis points and lines per configuration | profiles from (I1), (I4); incidence and pair counts | homologies of order 2, 3 | $x\le2$; $(9,9)$ for $x=18$; known $x=25$ |
| plane check (Lemma 4.2) | labellings of $\nu$-values in a plane $\sigma_r$ | (I1) and flag counts in $\sigma_r$ | configurations, order 2 homologies | CP-SAT on $1176$ configurations; all actual configurations |
| combined program (§4.3) | as type counting, over plane-checked full profiles | all of the above, exact linking | $x=24$, $(26,30)$ (case split) | $x=25$, $(21,28)$ |
| orbit lists (§4.3) | $\mathrm{PG}L(3,7)$-orbits of $k$-subsets of the axis | Lemma 4.1 and all conditions | homology pairs with $k\le16$ | orbit numbers, independently for $k\le12$ |
| grid model (§6) | $32$ integers per case | (I1), (I2), (I4) on $\ell_1,\ell_2$ and transversals | order 2 type $(2,2)$ | trivial and known classes |
| forms search (§7) | ternary forms $A_6,A_4,A_2$ | exact (Lemma 7.1) with local tables | $x=24$, $(26,30)$ | $x=25$ (§7.5) |

: Table 4.1. The relaxations and exact reformulations used for elements of orders $2$ and $3$.

### 4.1 Stage 1: fixed lines

Keep the fixed lines as Boolean variables and replace everything else by counts: point and plane counts with the domains of (I3) and a common residue modulo $8$; the pencil identities (I2) at fixed flags; the line equations (I1) of fixed lines; the fact that the non-fixed lines through a fixed point (in a fixed plane) come in orbits of size $p$; and, where stated, (I4) and (I5).

### 4.2 A planar model at a fixed point and a fixed plane

Let $E$ be a point and $\pi$ a plane with $E\notin\pi$, both fixed by $g$. For $Q\in\pi$ put $T(Q)=[\,EQ\in\mathcal{L}\,]$, and for a line $r\subset\pi$ put $S(r)=[\,r\in\mathcal{L}\,]$. Let $t_Q$ be the number of lines of $\mathcal{L}$ in $\pi$ through $Q$, $s_r$ the number of $Q\in r$ with $T(Q)=1$, $t=n_E=\sum T$, $s=m_\pi=\sum S$, and $D=(x-s-t)/8$. This is an integer: all $n_P$ are congruent modulo $8$, so are all $m_\pi$, and $n_P+m_\pi\equiv x$ on flags by (I2). Then (I2) gives $$
n_Q=x+8t_Q-s,\qquad m_{\langle E,r\rangle}=x+8s_r-t,$$ and for every flag $(Q,r)$ of $\pi$ the number of lines of $\mathcal{L}$ among the six lines of $\mathrm{pencil}(Q,\langle E,r\rangle)$ other than $EQ$ and $r$ equals $t_Q+s_r+D-T(Q)-S(r)$; if $g$ fixes $Q$ and $\langle E,r\rangle$, this is a sum of sizes of $g$-orbits on those six lines. On the line $EQ$ the six points other than $E,Q$ have counts with sum $8x+56T(Q)-t-n_Q$ by (I1) and, by (I4), sum of squares $K(x,T(Q))-t^2-n_Q^2-\sum_{r\ni Q}m_{\langle E,r\rangle}^2$; the counts are constant on $g$-orbits if $g$ fixes $EQ$. Dually for the six planes through $r$ other than $\pi$ and $\langle E,r\rangle$. Finally $T$ and $S$ are constant on $g$-orbits. This is a CP-SAT model with $114$ Boolean variables for each pair $(s,t)$.

### 4.3 Homologies

Let $g$ be a homology of order $p\in\{2,3\}$ with centre $C$ and axis $\pi_0$, and apply §4.2 with $E=C$ and $\pi=\pi_0$. Write $T_0=\{Q:T(Q)=1\}$ and $S_0=\{r:S(r)=1\}$, so $t=|T_0|=n_C$ and $s=|S_0|=m_{\pi_0}$; we call $(s,t)$ the *pair* of the class; $t_Q$ counts the lines of $S_0$ through $Q$ and $s_r$ the points of $T_0$ on $r$. Duality exchanges $s$ and $t$, so we may assume $s\le t$. Every point and line of the axis is fixed, so for every flag $(Q,r)$ of $\pi_0$ the number $t_Q+s_r+D-T(Q)-S(r)$ is a multiple of $p$ in $[0,6]$. On a line $CQ$ the six points other than $C,Q$ form $6/p$ orbits whose counts $u$ satisfy $$t+n_Q+p\textstyle\sum u=8x+56T(Q),\qquad t^2+n_Q^2+p\sum u^2+\sum_{r\ni Q}m_{\sigma_r}^2=K(x,T(Q)),$$ where $\sigma_r=\langle C,r\rangle$, $n_Q=x+8t_Q-s$ and $m_{\sigma_r}=x+8s_r-t$. These depend only on $T(Q)$, $t_Q$ and $X_Q=\sum_{r\ni Q}s_r^2$, so they give a finite table of allowed *point profiles* $(T,t_Q,X_Q)$; dually a table of *line profiles* $(S(r),s_r,Y_r)$ with $Y_r=\sum_{Q\in r}t_Q^2$. (We say profile rather than type to avoid a clash with the Jordan types of §2.4.)

**Lemma 4.1.** For a homology of order $2$, $t_Q+[\,Q\in T_0\,]\equiv t$ and $s_r+[\,r\in S_0\,]\equiv s\pmod 2$ for all points $Q$ and lines $r$ of the axis, and $s+t\equiv D\pmod 2$. For a homology of order $3$, $t_Q-[\,Q\in T_0\,]\equiv s+D$ and $s_r-[\,r\in S_0\,]\equiv t+D\pmod3$, and $s+t\equiv0\pmod 3$. In both cases $S_0$ is determined by $T_0$, and conversely.

*Proof.* For $p=2$ the flag values are even, so $\alpha_Q=t_Q+[\,Q\in T_0\,]$ and $\beta_r=s_r+[\,r\in S_0\,]$ satisfy $\alpha_Q+\beta_r\equiv D$ on every flag; the incidence graph of $\mathrm{PG}(2,7)$ is connected, so $\alpha\equiv a$ and $\beta\equiv b$ are constant. With $M$ the line--point incidence matrix of $\mathrm{PG}(2,7)$ this reads $M\chi_{T_0}+\chi_{S_0}\equiv b\mathbf 1$ and $M^{\top}\chi_{S_0}+\chi_{T_0}\equiv a\mathbf 1$ over $\mathbb{F}_2$. Since $M^{\top}M=MM^{\top}=7I+J\equiv I+J$ and $M\mathbf 1=8\cdot\mathbf 1\equiv0$, multiplying the first relation by $M^{\top}$ gives $a\equiv t$, and the second by $M$ gives $b\equiv s$; then $a+b\equiv D$. For $p=3$ the flag values are multiples of $3$, so $\alpha_Q=t_Q-[\,Q\in T_0\,]$ and $\beta_r=s_r-[\,r\in S_0\,]$ satisfy $\alpha_Q+\beta_r\equiv-D$, and as before $\alpha\equiv a$, $\beta\equiv b$ with $a+b+D\equiv0\pmod 3$. Now $M\chi_{T_0}-\chi_{S_0}\equiv b\mathbf 1$ and $M^{\top}\chi_{S_0}-\chi_{T_0}\equiv a\mathbf 1$ over $\mathbb{F}_3$, where $M^{\top}M=MM^{\top}\equiv I+J$ and $M\mathbf 1\equiv-\mathbf 1$. Multiplying the first relation by $M^{\top}$ and using the second gives $t-a\equiv-b$; multiplying the second by $M$ gives $s-b\equiv-a$. Adding, $s+t\equiv0$. Then $a\equiv t+b$ and $a+b\equiv-D$ give $a\equiv-t+D\equiv s+D$ and $b\equiv t+D$. (The relation $s+t\equiv0\pmod3$ also follows from $57x\equiv s+t\pmod 3$, since every line that is not fixed lies in an orbit of size $3$.) □

So for $p=2$, $S_0$ is the set of lines $r$ with $|r\cap T_0|\not\equiv s\pmod 2$, and many pairs $(s,t)$ are excluded at once.

*Type counting.* The eight lines through a point of profile $(T,t_Q,X)$ have classes $(S,s_r)$ with $\sum S=t_Q$, $\sum s_r=t+7T$, $\sum s_r^2=X$ and all flag values in $\{0,p,2p,\dots\}$; such a multiset is a *configuration* of the point, and dually for lines. Let $u_c$ ($w_d$) be the number of points (lines) of the axis with configuration $c$ ($d$). Counting incident point--line pairs by profile in two ways, and counting pairs of points (each on exactly one line) and pairs of lines (each meeting in exactly one point) by class, gives an integer program in the $u_c,w_d$ with $\sum u_c=\sum w_d=57$, $t$ points with $T=1$ and $s$ lines with $S=1$. If it is infeasible, so is the pair $(s,t)$.

*Plane check.* The next lemma refines type counting inside each plane through the centre. Let $g$ be an involution homology with centre $C=(0,0,0,1)$ and axis $\pi_0$, and use the affine chart of §7: points $(v,1)$ with $v\in\mathbb{F}_7^3$, origin $C$, and $g\colon v\mapsto-v$. A line $r$ of $\pi_0$ corresponds to a $2$-dimensional subspace $W_r$ of $\mathbb{F}_7^3$, and the affine part of $\sigma_r=\langle C,r\rangle$ is $W_r$. For each point $Q\in r$ fix a vector $q\in W_r$ representing it, and for each $Q_0\in r$ fix a linear form $\phi_{Q_0}$ on $W_r$ with kernel $\langle q_0\rangle$. The squares of $\mathbb{F}_7^\times$ form a cyclic group of order $3$ generated by $2$; write $\log$ for the discrete logarithm $\{1,2,4\}\to\mathbb Z/3$ to base $2$. All $n_P$ are congruent to $t$ modulo $8$; write $n_P=t+8\nu_P$.

**Lemma 4.2.** Let $\mathcal{L}$ be fixed by $g$, let $r$ be a line of $\pi_0$, and put $\delta(Q,Q_0)=\log\phi_{Q_0}(q)^2$ for $Q\ne Q_0$ on $r$.

1.  For $Q\in r$, the six points of $CQ$ other than $C,Q$ form three $g$-orbits $\{\pm\lambda q\}$; label them by $\log\lambda^2\in\mathbb Z/3$, and let $\nu_Q(k)$ be the common value of $\nu$ on the orbit with label $k$.

2.  The lines of $\sigma_r$ other than $r$ and the lines $CQ$ are the $48$ affine lines $p+\langle q_0\rangle$, $p\notin\langle q_0\rangle$; they form $24$ $g$-orbits $\{\pm p+\langle q_0\rangle\}$, three for each direction $Q_0\in r$, which we label by $\gamma=\log\phi_{Q_0}(p)^2$. The line with direction $Q_0$ and label $\gamma$ meets $CQ$, for $Q\ne Q_0$, in the orbit with label $\gamma-\delta(Q,Q_0)$.

3.  If $y_{Q_0,\gamma}$ indicates that the lines of this orbit lie in $\mathcal{L}$, then for every $Q_0$ and $\gamma$ $$\begin{gathered}
    \textstyle\sum_{Q\in r,\,Q\ne Q_0}\nu_Q\bigl(\gamma-\delta(Q,Q_0)\bigr)=s+7D-t_{Q_0}+7y_{Q_0,\gamma},\\
    \textstyle\sum_{\gamma}y_{Q_0,\gamma}=\tfrac12\bigl(t_{Q_0}+s_r+D-T(Q_0)-S(r)\bigr).
    \end{gathered}$$

*Proof.* (a) The points of $CQ$ off $C$ and $Q$ are the $(\lambda q,1)$, $\lambda\ne0$, and $g$ pairs $\lambda$ with $-\lambda$; the counts are $g$-invariant. (b) A line of $\sigma_r$ not through $C$ and not equal to $r$ meets $r$ in one point $Q_0$, its direction, and is $p+\langle q_0\rangle$ with $p\notin\langle q_0\rangle$; $g$ maps it to $-p+\langle q_0\rangle$, which is a different line, and the label does not depend on the choice of $p$ on the line because $\phi_{Q_0}(p+\mu q_0)=\phi_{Q_0}(p)$ and $\phi_{Q_0}(-p)^2=\phi_{Q_0}(p)^2$. Since $\phi_{Q_0}(p)$ takes the six values of $\mathbb{F}_7^\times$, there are three labels. For $Q\ne Q_0$, write $p=\alpha q+\beta q_0$; then the line meets $CQ$ in $(\alpha q,1)$, and $\phi_{Q_0}(p)=\alpha\phi_{Q_0}(q)$, so $\log\alpha^2=\gamma-\delta(Q,Q_0)$. (c) The line has the point $Q_0$ at infinity and one affine point on each $CQ$, $Q\ne Q_0$. By (I1), $n_{Q_0}+\sum(t+8\nu)=8x+56y$, and $n_{Q_0}=x+8t_{Q_0}-s$ by (3); with $x=s+t+8D$ this is the first equation. The six lines of $\mathrm{pencil}(Q_0,\sigma_r)$ other than $CQ_0$ and $r$ are the lines with direction $Q_0$; by §4.2 exactly $t_{Q_0}+s_r+D-T(Q_0)-S(r)$ of them lie in $\mathcal{L}$, and they come in $g$-orbits of size $2$. □

The triples $(\nu_Q(0),\nu_Q(1),\nu_Q(2))$ are constrained by the full profile of $Q$ (their sum and sum of squares are given by the equations of §4.3). So a line configuration, refined to the full profiles of its eight points, is admissible only if triples allowed by the tables can be assigned to the eight lines $CQ$ and labelled so that all $24$ equations of Lemma 4.2(c) hold. A small C program tests this exhaustively. Applied to the dual pair $(t,s)$, the same check tests point configurations. The *combined program* is type counting with plane-checked line configurations, plane-checked point configurations (from the dual pair), exact linking of full point and line profiles, and pair counting.

*Orbit lists.* A pair can also be settled by listing the $\mathrm{PG}L(3,7)$-orbits of $k$-subsets of $\mathrm{PG}(2,7)$ with $k=\min(s,57-s,t,57-t)$: for each orbit representative one undoes the complement where necessary, recovers the other set by Lemma 4.1 and tests every condition **for the original $(x,s,t)$**. Complementation is an equivariant bijection on the orbits of subsets, not a symmetry of the pair conditions — it changes $t$ to $57-t$, so $D=(x-s-t)/8$ need not stay integral — and the equations are therefore applied to the un-complemented data only. With nauty we listed the orbits for $k\le15$; their numbers are 1, 1, 2, 4, 7, 23, 82, 373, 1791, 8079, 33610, 127358, 438095, 1372509 and 3927961 for $k=1,\dots,15$. Every $16$-set is a one-point extension of a representative of a $15$-orbit, so testing all such extensions covers $k\le16$.

### 4.4 Placements, profiles and pruning: what the programs do

Three operations of §4.3 and §7 are used in every relaxation and are stated here once, precisely, because the auditability of the computation depends on them.

*Configurations and placements.* A *configuration* of a point $Q$ of the axis is the multiset of the pairs $(S(r),s_r)$ over the eight lines $r$ through $Q$: it records how many of the eight lines have each profile, not which line has which. A configuration is *realised* at $Q$ if the eight lines can be labelled by their profiles so that every condition of §4.3 holds; the plane check of Lemma 4.2 refines this by requiring, for each of the 24 direction orbits of $\sigma_r$, the labelled equation of Lemma 4.2(c). "Admissible at $Q$" always means *realisable by some placement and some labelling*, never that a particular placement was found. Since a class realises its own configuration at every axis point, realisability is a necessary condition, and testing all placements is what makes the test sound as a rejection test.

*Profiles and linking.* A point *triple* is $(T,t_Q,X_Q)$; a line *triple* is $(S,s_r,Y_r)$; a *configuration* of $Q$ is the multiset of line triples on the eight lines through $Q$, and a configuration of $r$ the multiset of point triples on the eight points of $r$. The linking check is the following linear system in the variables $u_c$ (points of the axis with point configuration $c$) and $w_d$ (lines of the axis with line configuration $d$), one equation for each pair (point triple $a$, line triple $b$):
$$\sum_{c:\,a(c)=a} u_c\, N_b(c) \;=\; \sum_{d:\,b(d)=b} w_d\, N_a(d),$$
where $a(c)$ is the point triple of the configuration $c$, $N_b(c)$ is the number of lines of triple $b$ in the point configuration $c$, and symmetrically for $b(d)$ and $N_a(d)$. The two sides count the flags $(Q,r)$ with $Q$ of triple $a$ and $r$ of triple $b$, once from the point side and once from the line side; a class satisfies every equation, so infeasibility of the system excludes the pair. This is what rules out pairs $(s,t)$ whose point and line tables are individually non-empty but cannot be matched. The implementation is `code/combo.py`; the equations are built from the pruned tables of §7.3 and solved by CP-SAT as an integer feasibility problem.

*Pruning.* One pass deletes a point profile if some line profile that it requires has already been deleted, and dually, iterating until nothing changes. A pass only deletes profiles that no actual class can have: if $\mathcal{L}$ is a class fixed by the element, every profile occurring in $\mathcal{L}$ survives every pass, by induction on the passes, because each of its required profiles also occurs in $\mathcal{L}$. Pruning therefore preserves all solutions; it is used only to shrink the tables. The implementation is `code/combo.py` (pruning and linking), `code/fastplane.py` with `code/c/planechk.c` (the plane check), and `code/forms/phi_prune2.py` (the pruned forms tables of §7.3); `CLAIMS.md` links each verdict to the log of the run that produced it.

## 5. Order 3

*Type $(2,2)$.* Stage 1 (§4.1) with (I1)--(I3) and the orbit structure only is infeasible for $x=18,21,24$.

*Type $(2,1,1)$.* Let $g=\mathrm{diag}(1,1,\omega,\omega^2)$, with fixed line $\ell_1=\langle e_0,e_1\rangle$ and isolated fixed points $E_2,E_3$. Take $E=E_2$ and $\pi=\langle\ell_1,E_3\rangle$ in §4.2. The $18$ fixed lines of $g$ are the lines $E_2Q$ for the nine fixed points $Q$ of $\pi$ (namely $E_2E_3$ and $E_2P$, $P\in\ell_1$) and the nine fixed lines of $\pi$ ($\ell_1$ and $E_3P$, $P\in\ell_1$). So an assignment of the fixed lines fixes $T$ and $S$ on the fixed points and lines of $\pi$; on $E_2Q$ for fixed $Q$ the six further points form two $g$-orbits, as do the six further planes through a fixed line $r$, and the six pencil lines of a fixed flag. The normaliser of $\langle g\rangle$ acts on the $18$ fixed lines as $\mathrm{PG}L(2,7)\times C_2$: $\mathrm{PG}L(2,7)$ acts on $\ell_1$ and hence on the lines $E_2P$ and $E_3P$, and an element swapping $E_2$ and $E_3$ (which maps $g$ to $g^{-1}$) swaps $E_2P$ with $E_3P$. The number of its orbits on all $2^{18}$ assignments of $0$ and $1$ to the fixed lines is $804$ (by Burnside's lemma, and confirmed by enumeration). *For each of $x=18,21,24$ and each of the $804$ assignments, the planar model is infeasible for every admissible $(s,t)$* (about $150$ seconds per parameter). As a check, for $x=25$ eight assignments are not refuted, among them those of the Bruen--Drudge class and of $\mathcal{L}''$. (Stage 1 alone had left $2$, $2$ and $3$ assignments for $x=18,21,24$.)

*Homology.* Type counting (§4.3) with pair counting is infeasible for every pair $(s,t)$ allowed by Lemma 4.1, for $x=18,21,24$. Independently, the planar model of §4.2 (with the case distinction whether $T_0$ contains a $4$-arc, which may then be taken to be the standard frame, or lies in a line plus a point) is infeasible for every pair when $x=18,21$; for $x=24$ it left $(18,30)$ and $(30,42)$, and the orbit lists confirm $(30,42)$.

So *no class with $x\in\{18,21,24\}$ is fixed by an element of order $3$.*

## 6. Order 2

*$g^2=-1$.* This element fixes no point and $50$ lines (a spread). Stage 1 is infeasible: for $x=21,24$ with (I1)--(I4), for $x=18$ with (I1)--(I5).

*Type $(2,2)$.* Let $\ell_1,\ell_2$ be the two pointwise fixed lines (the eigenspaces), and $P\in\ell_1$, $Q\in\ell_2$.

**Lemma 6.1.** For an involution of type $(2,2)$ fixing $\mathcal{L}$ there are functions $f$ on $\ell_1$ and $h$ on $\ell_2$ with $[\,PQ\in\mathcal{L}\,]\equiv f(P)+h(Q)\pmod 2$ for all $P\in\ell_1$, $Q\in\ell_2$.

*Proof.* On the plane $\langle\ell_1,Q\rangle$ the involution acts as a homology with axis $\ell_1$ and centre $Q$. So the pencil of lines through $P$ in this plane consists of two fixed lines, $\ell_1$ and $PQ$, and three orbits of size $2$. By (I2), $n_P+m_{\langle\ell_1,Q\rangle}-x=8\bigl([\,\ell_1\in\mathcal{L}\,]+[\,PQ\in\mathcal{L}\,]+2k\bigr)$ for some integer $k$, so $[\,PQ\in\mathcal{L}\,]\equiv\bigl(n_P-x+m_{\langle\ell_1,Q\rangle}\bigr)/8-[\,\ell_1\in\mathcal{L}\,]\pmod 2$. As all $n_P$ are congruent modulo $8$ and so are all $m_\pi$, the number $(n_P-n_{P_0})/8$ is an integer for a fixed $P_0\in\ell_1$, and $(n_{P_0}-x+m_{\langle\ell_1,Q\rangle})/8$ is an integer; take $f(P)=(n_P-n_{P_0})/8$ and $h(Q)=(n_{P_0}-x+m_{\langle\ell_1,Q\rangle})/8-[\,\ell_1\in\mathcal{L}\,]$. □

Up to $\mathrm{PG}L(2,7)$ on each line, and with the values $[\,\ell_i\in\mathcal{L}\,]$, there are $400$ cases per parameter. Stage 1 rules out $387$, $392$ and $394$ of them for $x=18,21,24$. Up to the normaliser of $\langle g\rangle$ (which also swaps $\ell_1,\ell_2$) and the substitution $(f,h)\mapsto(1-f,1-h)$ the survivors form $3$, $2$ and $2$ classes. The point-weight model with the fixed lines imposed shows that all are infeasible except one class for $x=24$ (both $\ell_i$ in $\mathcal{L}$, $|f|=1$, $|h|=5$), which is settled by the following *grid model*; the grid model alone in fact settles all $400$ cases for $x=24$. Write $R_i$ for the points of $\ell_1$, $Q_j$ for those of $\ell_2$, $A_j=m_{\langle\ell_1,Q_j\rangle}$ and $B_i=m_{\langle\ell_2,R_i\rangle}$. Every point off $\ell_1\cup\ell_2$ lies on exactly one transversal $R_iQ_j$, whose six further points form three $g$-orbits, as do the six further planes through it. We impose the pencil identities at $R_i$ and $Q_j$ in the planes $\langle\ell_1,Q_j\rangle$ and $\langle\ell_2,R_i\rangle$ (for example $n_{Q_j}+A_j-x=8\sum_i[\,R_iQ_j\in\mathcal{L}\,]$), the line equations and pattern identities of $\ell_1,\ell_2$, and for each of the $64$ transversals the existence of point-orbit counts $u_1,u_2,u_3$ and plane-orbit counts $w_1,w_2,w_3$ with $n_{R_i}+n_{Q_j}+2\sum u=8x+56M_{ij}=A_j+B_i+2\sum w$ and $n_{R_i}^2+n_{Q_j}^2+A_j^2+B_i^2+2\sum u^2+2\sum w^2=K(x,M_{ij})$, where $M_{ij}=[\,R_iQ_j\in\mathcal{L}\,]$. This model has $32$ integer variables. It accepts the actual data of the trivial classes and of all six known classes with $x=25$ (each has involutions of this type), for $x=25$ it leaves $32$ of the $400$ cases, and for $x=24$ it is infeasible in all $400$ cases ($4$ seconds in total).

*Homologies.* Type counting (§4.3) gives:

-   $x=18$: of the $64$ candidate pairs $(s,t)$ with $s\le t$, $32$ violate Lemma 4.1, and all others except $(9,9)$ and $(57,57)$ are infeasible. The pair $(9,9)$ has one planar solution up to $\mathrm{PG}L(3,7)$; with the $114$ fixed lines set to this solution, the orbit model of §3 for the homology (with (I2), (I4) and (I5) added) is infeasible; $(57,57)$ is impossible because a class containing a point-star, minus that star, would be a class with parameter $17$.

-   $x=21$: of $49$ pairs, $24$ violate Lemma 4.1 and all others are infeasible.

-   $x=24$: of $49$ pairs, $24$ violate Lemma 4.1, and all others are infeasible except $(18,38)$, $(22,34)$ and $(26,30)$.

Pair counting is needed only for $(25,25)$ ($x=18$), $(14,15),(22,23),(30,31)$ ($x=21$) and $(6,18)$ ($x=24$). With plane-checked line configurations, $(18,38)$ keeps $1565$ of $42117$ line configurations and $(22,34)$ keeps $2273$ of $78706$, and both integer programs are infeasible. The orbit lists confirm all verdicts for the $66$ pairs with $k\le16$ not excluded by Lemma 4.1 ($26$, $20$ and $20$ pairs for $x=18,21,24$).

So *no class with $x\in\{18,21\}$ is fixed by an involution, and for $x=24$ only an involution homology with $\{s,t\}=\{26,30\}$ remains.* By duality we may take $(s,t)=(26,30)$: the axis contains $26$ lines of $\mathcal{L}$ and the centre lies on $30$.

## 7. The last case: $x=24$ and an involution homology with $(s,t)=(26,30)$

For this pair the plane check keeps $6458$ of $185060$ line configurations, and the same check on the dual pair $(30,26)$ keeps $7414$ of $183464$ point configurations ($22$ point profiles and $22$ line profiles). The combined program was not decided by CP-SAT ($50$ minutes) or by SCIP and HiGHS ($40$ minutes each).

### 7.1 A case split

Call a point $Q$ of the axis a *P1 point* if $t_Q=1$ and a *P7 point* if $t_Q=7$, and a line $r$ of the axis an *L1 line* if $s_r=1$ and an *L7 line* if $s_r=7$. Split the combined program according to which of the four kinds occur ($16$ subcases). The $8$ subcases in which neither P1 points nor L7 lines occur, or L1 lines occur without both P1 points and L7 lines, are infeasible, each in about $2$ seconds and with two CP-SAT seeds. As a check with an unrelated solver, the same eight models were exported and solved with SCIP 10 [scip], with the pair-counting products as quadratic constraints: all eight are infeasible, each in at most $3$ seconds. (As a positive control, the exported model for $x=25$, $(21,28)$, with all variables fixed to a solution found by CP-SAT, is feasible for SCIP.) Hence: *a class with this homology has a P1 point or an L7 line.*

### 7.2 The forms description

Choose coordinates with $g=\mathrm{diag}(1,1,1,-1)$, write points as $(v,w)$ with $v\in\mathbb{F}_7^3$, $w\in\mathbb{F}_7$, so that $C=(0,0,0,1)$ and $\pi_0\colon w=0$, and use the affine chart $w=1$ with origin $C$; then $g$ acts as $v\mapsto-v$, and $\pi_0$ is the plane at infinity.

**Lemma 7.1.** Let $\mathcal{L}$ be a $g$-invariant class with $x=24$ and $(s,t)=(26,30)$. Then $n_P=6+8r_P$ with $r_P\in\{0,1,\dots,6\}$, and there are ternary forms $A_6,A_4,A_2$ over $\mathbb{F}_7$ of degrees $6,4,2$ such that, modulo $7$, $$
r(v)\equiv 3+A_6(v)+A_4(v)+A_2(v)\ \ (v\neq0),\qquad r(C)=3,\qquad r(Q)\equiv A_6(Q)+4\ \ (Q\in\pi_0).$$ Conversely, ternary forms $A_6,A_4,A_2$ define, through (4), a $g$-invariant class with $x=24$ and $n_C=30$ if and only if every line of $\mathrm{PG}(3,7)$ has $r$-sum $18$ or $25$ and $\sum_Pr_P=1068$. (The converse does not force $s=26$; this only enlarges the set searched below.)

*Proof.* By (I2) all $n_P$ are congruent modulo $8$ to $n_C=t=30$, and $0\le n_P\le57$, so $n_P\in\{6,14,\dots,54\}$. These seven values are distinct modulo $7$, so $r$ is determined by $n\bmod 7$. Let $F$ be the sextic of Lemma 2.2. Since $F\circ g$ is also a sextic with the same values, and a non-zero sextic does not vanish on all points, $F=F\circ g$, so $F$ is even in $w$: $F=A_6(v)+w^2A_4(v)+w^4A_2(v)+w^6A_0$ with $A_0\equiv n_C-x=6$. Substituting $n=6+8r\equiv r+6$ and $n-24\equiv F$ gives (4) (at $(v,1)$ the four terms are $A_6(v)+A_4(v)+A_2(v)+6$, and on $\pi_0$ only $A_6$ remains). The converse is Lemma 2.1 with $n=6+8r$: the line conditions become $\sum_{P\in\ell}r_P\in\{18,25\}$ and $\sum_Pn_P=456\cdot24$ becomes $\sum r_P=1068$. □

So a class with this homology is a triple $(A_6,A_4,A_2)$, that is $28+15+6=49$ coefficients in $\mathbb{F}_7$. For the dual pair $(30,26)$ the same argument gives $n_P=2+8r_P$, line sums $22$ or $29$, $r(C)=3$, $r(v)\equiv3+A_6+A_4+A_2$ and $r(Q)\equiv A_6(Q)+1$ on the axis.

### 7.3 Local tables

Every line of $\mathrm{PG}(3,7)$ lies in one of the $57$ planes $\sigma_r=\langle C,r\rangle$ ($r$ a line of $\pi_0$) or in $\pi_0$, and the lines of $\pi_0$ are the lines at infinity of these planes. So the line conditions of Lemma 7.1 split into $57$ planar conditions. The one for $\sigma_r$ involves only the restrictions of $A_6,A_4,A_2$ to the $2$-dimensional subspace $W_r$ of $\mathbb{F}_7^3$ belonging to $r$: binary forms with $7+5+3$ coefficients.

**Definition.** $\Phi$ is the set of triples $(B_6,B_4,B_2)$ of binary forms of degrees $6,4,2$ on $W\cong\mathbb{F}_7^2$ such that, with $r$ defined on the plane $\sigma=\mathrm{PG}(W\oplus\mathbb{F}_7)$ by (4),

1.  every line of $\sigma$ has $r$-sum $18$ or $25$;

2.  with $m$ the number of lines of $\sigma$ of sum $25$, every point $P$ of $\sigma$ lies on exactly $r_P+(m-18)/8$ lines of sum $25$ (this is (I2) in $\sigma$);

3.  $T(Q)\equiv t_Q$ for the points $Q$ at infinity and $S(r)\equiv s_r\pmod 2$ (Lemma 4.1), where $t_Q=r_Q+1$, $T(Q)$ indicates that $CQ$ has sum $25$, $S(r)$ that the line at infinity $r$ has sum $25$, and $s_r=\sum_{Q\in r}T(Q)$;

4.  $(S(r),s_r,Y_r)$ with $Y_r=\sum_{Q\in r}t_Q^2$ is an allowed line profile (§4.3).

Conditions (a)--(d) are necessary, so the restriction of a class to every line of $\pi_0$ lies in $\Phi$ (after identifying $W_r$ with $\mathbb{F}_7^2$; $\Phi$ is invariant under $\mathrm{GL}(2,7)$). We enumerated $\Phi$ exhaustively: the values of $B_6$ at the eight points at infinity up to $\mathrm{PG}L(2,7)$, and then all $7^8$ pairs $(B_4,B_2)$. Up to $\mathrm{PG}L(2,7)$ on $B_6$, $618709$ triples satisfy (a)--(c) and $357073$ also (d). Each element of $\Phi$ determines the full profiles $(T,t_Q,X_Q)$ of the eight points of $r$ (the values on $CQ$ give $X_Q$ by (I4)), hence a line configuration; the same computation for $(30,26)$ gives point configurations. Keeping only the elements whose configurations survive the mutual consistency pruning of profiles leaves $90634$ elements ($25254188$ without the reduction by $\mathrm{PG}L(2,7)$), and $94395$ ($27089100$) for $(30,26)$. The configurations occurring in the pruned tables are exactly the $6458$ line and $7414$ point configurations accepted by the plane check, which cross-checks the two independent computations.

### 7.4 The search

By the case split it suffices to find all triples of ternary forms whose restrictions to all $57$ lines of $\pi_0$ lie in the pruned table and which have an L7 line, and, for the dual pair $(30,26)$, all triples with a line $r$ with $s_r=1$: a P1 point of a class is, in the dual class, a line of the axis with $s_r=1$, and the dual class is fixed by a homology with $(s,t)=(30,26)$. There are $90$ entries of the **reduced** table with $s_r=7$ for $(26,30)$, in $20$ orbits under $\mathrm{GL}(2,7)$, and $18$ reduced entries with $s_r=1$ for $(30,26)$, in $3$ orbits. A reduced entry fixes the restriction of $B_6$ to the line; it stands for a full invariant subset together with a choice of distinguished direction, that is, for eight labelled restrictions. The counts $90$ and $18$ are therefore reduced counts, not cardinalities of full $\mathrm{GL}(2,7)$-orbits, whose sizes are multiples of eight. Expanding a reduced seed to the labelled lookup entries is done by applying the eight substitutions of the distinguished direction to the triple $(B_6,B_4,B_2)$; the orbit numbers $20$ and $3$, and every use the search makes of the labelled table, are unaffected by the convention.

The search uses the centraliser of $g$, which contains $\mathrm{GL}(3,7)$ acting on $v$; it acts on triples of forms by substitution and maps solutions to solutions, because the conditions of Lemma 7.1 are conditions on all lines of $\mathrm{PG}(3,7)$ and $\mathrm{GL}(3,7)$ permutes the lines.

**Lemma 7.3.**

1.  $\mathrm{GL}(3,7)$ acts transitively on the lines of $\pi_0$, and the stabiliser of $W_r$ induces the full group $\mathrm{GL}(W_r)\cong\mathrm{GL}(2,7)$ on $W_r$. So a solution with an element of a given $\mathrm{GL}(2,7)$-orbit of the table on some line of $\pi_0$ is equivalent to one with a chosen representative on a chosen line $r_1$.

2.  Let $P\in r_1$ and let $r_2\ne r_1$ be a line through $P$. Choose $p\in W_{r_1}\cap W_{r_2}$ representing $P$ and $u\in W_{r_2}\setminus\langle p\rangle$. The elements of $\mathrm{GL}(3,7)$ that fix $W_{r_1}$ pointwise and map $W_{r_2}$ to itself act on $W_{r_2}$ as the $42$ maps $p\mapsto p$, $u\mapsto\beta p+cu$ ($\beta\in\mathbb{F}_7$, $c\in\mathbb{F}_7^\times$), and all $42$ occur. They fix the restrictions to $r_1$. So, given the restriction to $r_1$, the restriction to $r_2$ may be taken up to this group.

*Proof.* (a) $\mathrm{GL}(3,7)$ is transitive on $2$-dimensional subspaces, and a linear map of $W_r$ extends to $\mathbb{F}_7^3$. (b) Write $W_{r_1}=\langle p,u'\rangle$ and $\mathbb{F}_7^3=\langle p,u',u\rangle$. A map fixing $p,u'$ and sending $u$ to $\beta p+cu$ is invertible for $c\ne0$, fixes $W_{r_1}$ pointwise and preserves $W_{r_2}=\langle p,u\rangle$; conversely any such map has this form on $W_{r_2}$. □

We do not use the full residual stabiliser of the seed — for example the substitution $w\mapsto cw$, which multiplies $A_4$ by $c^2$ and $A_2$ by $c^4$ and is already induced by $\mathrm{GL}(3,7)$ projectively, or the choice of $r_1$ among several lines carrying a seed — so some work is repeated; the search remains exhaustive. For each *seed*:

1.  Put the seed on a line $r_1$ of $\pi_0$ ($\mathrm{GL}(3,7)$ acts transitively on these lines, and the stabiliser of $W_{r_1}$ induces $\mathrm{GL}(2,7)$ on it). This fixes $3$ coefficients of $A_2$, $5$ of $A_4$ and $7$ of $A_6$.

2.  Choose a point $P\in r_1$ and a line $r_2\ni P$. By Lemma 7.3(b), try one element of the table per orbit of the group of $42$ substitutions among those that agree with the seed at $P$.

3.  Choose a line $r_3\not\ni P$ and try every element of the table that agrees with $r_1$ and $r_2$ at the two intersection points. After such a *triangle*, $A_2$ is determined and $A_4$ and $A_6$ have $3$ and $10$ free coordinates.

4.  *Test on $A_4$.* Each of the $36$ lines meeting the triangle in three points other than its vertices must carry an element of the table with the given values at those three points (found in an index of the table by the values at three points). Each such element determines two of the three free coordinates of $A_4$; the admissible values of the free coordinates are intersected over the $36$ lines.

5.  If a value survives, a depth-first search over the remaining lines (always branching on the line with the fewest consistent table elements) completes $A_4$ and $A_6$, and every solution is checked on all $2850$ lines of $\mathrm{PG}(3,7)$.

Steps 2--5 are exhaustive, and each choice made in them is either arbitrary (any point, any line) or justified by Lemma 7.3, so every class with this homology and a seed on some line is found.

### 7.5 Validation

For $x=25$ the corresponding tables contain all $57$ restrictions of the Bruen--Drudge class at its involution homology, which has $(s,t)=(21,28)$, and of the complements of the Bruen--Drudge class and of the computer class at theirs, which have $(s,t)=(28,21)$; this holds also after pruning. Run for $x=25$ and $(21,28)$ from the $2$ seed orbits with $s_r=7$, the search returns $35$ triples. Each is a Cameron--Liebler class with parameter $25$ (checked on all lines), and their point characters are those of the Bruen--Drudge class, of the computer class and of the complement of $\mathcal{L}''$. With the restrictions of the Bruen--Drudge class to $r_1$ and $r_2$ imposed, the search returns $6$ classes with $x=25$, all with the point characters of the Bruen--Drudge class, and one of them is the Bruen--Drudge class itself.

These runs test soundness. As a regression test for missed solutions — not a proof of completeness — we computed with independent code (§10) the stabilisers of the six known classes with $x=25$ and of their duals, and collected their involution homologies by sampling random elements of the stabilisers. This gives $305$ pairs (class, homology) with $(s,t)=(21,28)$, in six of the twelve classes. Each of them has an L7 line, and all $305$ are recovered by the search, as pairs (class, homology) up to collineation. This does not test coverage of an unsampled seed orbit or of a missing labelled entry; exhaustive coverage rests on Lemmas 7.1 and 7.3 and on the runs themselves. (The rerun with the corrected counters of §7.6 gives the same $35$ solutions; of its $21423684$ triangles, $21242$ pass the test on $A_4$.)

### 7.6 Result

For $x=24$ the $20$ seeds for $(26,30)$ give $390570289$ triangles and the $3$ seeds for $(30,26)$ give $62796885$, together $453367174$. Only $69$ of them pass the test on $A_4$ ($45$ for $(26,30)$, from $5$ of the $20$ seeds, and $24$ for $(30,26)$), and from these the depth-first search, which visits $1631$ nodes in all, finds no completion. So there are no solutions. (These numbers are from a rerun with corrected counters; the original run gave the same triangle counts and no solutions.) The search takes about two hours of CPU time. For comparison, the validation run for $x=25$ (§7.5) has $21242$ survivors among $21423684$ triangles.

**Theorem 7.4.** No Cameron--Liebler line class of $\mathrm{PG}(3,7)$ with parameter $24$ is fixed by an involution homology.

*Proof of Theorem 1.1.* By Table 3.1 and Sections 5, 6 and Theorem 7.4, no class with $x\in\{18,21,24\}$ is fixed by a collineation of prime order. A class and its complement have the same stabiliser. □

**Proposition 7.5.** Independently of Theorem 7.4, the other results already imply that the stabiliser of a class with $x=24$ has order at most $2$.

*Proof.* By Table 3.1 and Sections 5 and 6, the stabiliser $H$ is a $2$-group all of whose involutions are homologies. The group $H$ is a $2$-group; if $|H|\le2$ there is nothing to prove, and otherwise $H$ has a central involution. Suppose that $H$ has two distinct involutions. Then it has a central involution $h$ and another involution $k$ commuting with $h$; after conjugation $h=\mathrm{diag}(1,1,1,-1)$. Lifts satisfy $KH=\lambda HK$, and comparing eigenvalue multiplicities gives $\lambda=1$, so $K$ preserves the eigenspaces of $H$: $K=A\oplus\mu$ with $A^2=cI_3$ and $\mu^2=c$. In odd dimension $A^2=cI_3$ forces $c$ to be a square (otherwise the minimal polynomial of $A$ is the irreducible $X^2-c$), so we may take $c=1$; then $A$ is diagonalisable with eigenvalues $\pm1$, and $k\ne h$ implies that $k$ or $hk$ is of type $(2,2)$, which is excluded. So $H$ has a unique involution $h$, and is therefore cyclic or generalised quaternion. If $|H|\ge4$, then $H$ contains $g$ of order $4$ with $g^2=h$. A lift satisfies $G^2=cH$, so $G$ commutes with $H$ and $G=A\oplus\mu$ with $A^2=cI_3$ and $\mu^2=-c$. The first forces $c$ to be a square, and then $-c$ is not, as $-1$ is a non-square in $\mathbb{F}_7$; a contradiction. □

## 8. What the results rely on

Apart from the lemmas proved here and the identities (I1)--(I5), the proof relies on the correctness of the programs and of the solvers. Every infeasibility was obtained with the case data imposed as hard constraints (solving with CP-SAT assumptions sometimes returned "infeasible" exactly at the time limit, so we do not use it), and most were confirmed by a second model or a second solver seed, as stated. Each program was first tested on cases with known solutions (§10).

The computational dependencies are as follows. **Theorem 1.2** rests on the orbit models of §3 for orders $19$, $7$ and $5$ (Table 3.1) together with the prior parameter exclusions and the divisibility steps; for part (2) the negative order-7 entries at $18$, $21$, $24$ are needed, and the unfinished $x=25$ enumeration is not. **Theorem 1.1 at $x=18$ and $21$** rests on the §3 negative results, the three order-3 exclusions of §5, and the involution exclusions of §6 at the respective parameter; no §7 computation is needed. **Theorem 1.1 at $x=24$** rests on the same for the odd prime orders, on the §6 grid and homology reductions, and — for the last remaining pair — on the case split of §7.1, the local tables and seeds of §7.3–7.4 and both no-completion runs. **Proposition 7.5** needs only the odd-order exclusions and the two non-homology involution types at $x=24$.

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
| full §7 replay | `scripts/run_forms_x24.sh all` on `jack`, from the shipped data only: the four pruned local tables regenerate **byte-identical** to the shipped ones (90 634 and 94 395 entries, 6 458 line and 7 414 point configurations), the 20 and 3 seed orbits are recomputed, the $x=25$ validation gives 21 423 684 triangles, 21 242 survivors and 35 solutions (all verified), and the $x=24$ search gives 390 570 289 + 62 796 885 = 453 367 174 triangles and **no solution** — every count the paper quotes |
| not re-run here | the orbit-list enumeration (about 1 hour; `pynauty` could not be installed on the re-run machine), the type-counting and planar-model sweeps, and the grid model |

**Tests on cases with known solutions.** Each program was tested on positive instances before it was used to exclude anything, and the checks are in the supplement (Appendix A of the original, `CLAIMS.md`, and the logs). The orbit and point-weight models rediscover the Drudge class at $q=3$, the classes of parameters 10, 12 and 13 at $q=5$ under the appropriate elements, the trivial classes at $q=7$ under orders 7 and 19, the Bruen–Drudge class and its complement under a cyclic group of order 25, the six classes of §3 under type (3,1), and $x=2$ under orders 2 and 3. The planar model accepts the actual data of 64 automorphisms of the known classes. The type counting and the plane check are feasible on every case with known solutions, and the C plane check agrees with a CP-SAT formulation on 1 176 configurations and accepts every actual configuration of the six known classes. The grid model accepts the trivial classes and the six known classes. The forms search recovers the Bruen–Drudge class among six solutions when its restrictions to two lines are imposed, and returns 35 classes at $x=25$, all verified on all lines.

**Independent re-implementations.** A second code base, written from scratch and sharing only the data files, checks: $|\mathrm{PGL}(4,7)|$; the line orbits and fixed lines of all thirteen rows of Table 3.1; the rank 316 and that the 84 sextic monomials span the left kernel; the identities (I1)–(I5) and Lemma 2.1 on every point, line and flag of six classes built from scratch; the whole of Table 3.1 for orders 5, 7, 19 and 25 by an orbit model based on (1); the count 804 of §5 by Burnside's lemma; the numbers of $\mathrm{PGL}(3,7)$-orbits on $k$-subsets of $\mathrm{PG}(2,7)$ for $k\le12$; Hamada's formula for all primes $p<200$; and the translation of the eight case-split models to SCIP with a positive control. The completeness test of §7.5 uses this second code base.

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
