**Conventions.** A *configuration* (`Cfg`) is a finite point–line incidence structure with 400 points and 2850 lines, in which every line has exactly 8 points, every point lies on exactly 57 lines, and any two distinct points lie on exactly one common line. A *spread* of a configuration is a set of lines whose point sets are pairwise disjoint and together cover every point.

**A general ambiguity for 1–3.** The coefficient domain R is not bound in the signatures shown. I read it as an arbitrary commutative (semi)ring; statement 1 only needs a commutative additive monoid, while 2 and 3 need the numerals 57 and 56 to make sense. The intended domain might equally be ℤ, ℚ or a field.

## The statements

1. **Spread sum.** Let a configuration, a spread S of it, a function w from points to R, a function χ from lines to R, and an element x of R be given. Suppose χ(ℓ) = Σ_{P on ℓ} w(P) for every line ℓ, and Σ_{all points P} w(P) = x. Then Σ_{ℓ ∈ S} χ(ℓ) = x.

2. **Total of a point-weighted line function.** In any configuration, let w be a function from points to R and χ a function from lines to R with χ(ℓ) = Σ_{P on ℓ} w(P) for every line ℓ. Then Σ_{all lines ℓ} χ(ℓ) = 57 · Σ_{all points P} w(P).

3. **Star sum.** In any configuration, for every function w from points to R and every point P: Σ_{ℓ through P} Σ_{Q on ℓ} w(Q) = 56·w(P) + Σ_{all points Q} w(Q).

4. **Point-weight criterion (over ℚ).** In any configuration, let x be a rational number and n a rational-valued function on points. Suppose
   - Σ_{all P} n(P) = 456·x, and
   - for every line ℓ, Σ_{P on ℓ} n(P) is either 8x or 8x + 56.

   Then there exists a rational-valued function χ on lines such that
   - (a) χ(ℓ) ∈ {0, 1} for every line ℓ (so χ is the indicator of a set of lines);
   - (b) for every spread S, Σ_{ℓ ∈ S} χ(ℓ) = x (the set meets every spread in exactly x lines);
   - (c) for every point P, Σ_{ℓ through P} χ(ℓ) = n(P) (exactly n(P) lines of the set pass through P).

   Nothing is assumed about x or n being integral, and no uniqueness of χ is asserted.

5. **Point weights are congruent mod 8.** A *plane datum* (`PlaneData`) on a configuration consists of an arbitrary set of "planes", a relation "P lies on π" between points and planes, an integer m(π) for each plane, an integer x, an integer t(P, π) for each point–plane pair, and an integer n(P) for each point, subject to the single axiom n(P) + m(π) = x + 8·t(P, π) whenever P lies on π. 
   - Statement: for any configuration and any plane datum on it, suppose that for all points P, Q (including P = Q) there is a plane π containing both. Then n(Q) − n(P) is divisible by 8 in ℤ for all points P, Q.
   - AMBIGUOUS: the weights n(P) here are an abstract integer function supplied by the plane datum. The signature does not tie them to the quantity n_χ(P) = Σ_{ℓ through P} χ(ℓ) for any line function χ, nor m(π) to a count of lines in π, nor "planes" to actual subspaces. One reading is "a purely formal consequence of the flag relation". The other, suggested by the name, is "the numbers of lines of a line class through two points are congruent mod 8"; that reading follows only once such a plane datum is constructed, which the statement does not do.

6. **Star identity (pure integer algebra).** Let I be a finite index set with exactly 57 elements, k a function from I to ℤ, and n, x integers. Suppose Σ_{π∈I} k(π) = 8n and Σ_{π∈I} k(π)² = n² + 7n. Then Σ_{π∈I} (x + 8k(π) − n)² = −7n² + (448 + 14x)·n + 57x². Despite the name, the configuration does not enter the statement.

7. **Pattern identity (over ℚ).** Let t = (t_{ij}) be an 8×8 rational matrix of the form t_{ij} = a_i + b_j for rational vectors a, b of length 8. Then the sum of the squares of the 8 row sums plus the sum of the squares of the 8 column sums equals 8·Σ_{i,j} t_{ij}² + (Σ_{i,j} t_{ij})² / 8.

8. **Sextic count.** The number of 4-tuples (m₀, m₁, m₂, m₃) with each m_i ∈ {0,…,6} and m₀+m₁+m₂+m₃ = 6 is 84.
   - AMBIGUOUS: the entries have type "integers below 7", and the signature does not show whether the sum is taken in the natural numbers or in that type, where addition is mod 7.
   - Reading (a), natural-number sum: this counts the degree-6 monomials in 4 variables, and 84 is correct.
   - Reading (b), sum mod 7: this counts 4-tuples over ℤ/7 with sum ≡ 6, which is 7³ = 343, so the statement would be false.

9. **"Kernel dimension".** 400 − 316 = 84 as natural numbers. The name suggests a dimension of a kernel (400 minus a rank of 316), but no rank or kernel appears in the statement.

10. **Ternary, degree 6.** The number of triples (m₀, m₁, m₂) with entries in {0,…,6} and sum 6 is 28. AMBIGUOUS in the same way as 8: with a natural-number sum this is the count of degree-6 monomials in 3 variables (true); with a sum mod 7 the count would be 49 (false).

11. **Ternary, degree 4.** The number of triples with entries in {0,…,6} and sum 4 is 15. AMBIGUOUS as in 8: true for the natural-number sum; mod 7 the count would be 49.

12. **Ternary, degree 2.** The number of triples with entries in {0,…,6} and sum 2 is 6. AMBIGUOUS as in 8: true for the natural-number sum; mod 7 the count would be 49.

13. **Ternary total.** 28 + 15 + 6 = 49.

14. **Power sums over ℤ/7, low exponents.** For every natural number k < 6, Σ_{a ∈ ℤ/7} a^k = 0 in ℤ/7. This includes k = 0, where 0⁰ = 1 and the sum is 7 = 0.

15. **Power sum over ℤ/7, exponent 6.** Σ_{a ∈ ℤ/7} a⁶ = −1 in ℤ/7.

16. **Fixed-line congruence.** For natural numbers x, f, p, k with 57x = f + p·k, we have 57x ≡ f (mod p). Here p is not assumed prime, or even nonzero.

17. For every natural number x, if 5 divides 57x then 5 divides x.

18. **"Type 4 exclusion".** For x in ℤ/7, if 57x = 0 or 57x = 1 in ℤ/7, then x = 0 or x = 1.

19. **"Order of PGL".** 7⁶ · 48 · 342 · 2400 = 2¹⁰ · 3⁴ · 5² · 7⁶ · 19 as natural numbers. The left side is the usual formula for |PGL(4,7)|, but no group appears in the statement.

20. Every prime p dividing 2¹⁰ · 3⁴ · 5² · 7⁶ · 19 is one of 2, 3, 5, 7, 19.

21. **Stabiliser of a complement.** Let a group G act on a set X and let L be a subset of X. Then the setwise stabiliser of the complement X \ L equals the setwise stabiliser of L, where G acts on subsets by g·L = {g·x : x ∈ L}.

22. **Trivial stabiliser.** Let G be a finite group of order 2¹⁰ · 3⁴ · 5² · 7⁶ · 19 acting on a set X, and let L be an element of X. Suppose every non-identity g ∈ G whose order is a prime p ∈ {2, 3, 5, 7, 19} satisfies g·L ≠ L. Then the stabiliser of L in G is the trivial subgroup.
   - L is an element of X here, not a subset. To apply this to a line set one takes X to be a set of line sets.

## Trivially true or vacuous as written

- **9, 13, 19** are closed numerical identities. They are true by evaluation and carry no geometric or group-theoretic content; whatever "kernel dimension" or "order of PGL(4,7)" they are meant to record is not in the statement.
- **16** just unpacks the definition of congruence: any number of the form f + pk is ≡ f mod p. The factor 57, the variable x and any primality of p play no role.
- **18** is a tautology: 57 = 1 in ℤ/7, so the hypothesis "57x ∈ {0,1}" is literally the conclusion "x ∈ {0,1}". It excludes nothing.
- **17, 20** are true but elementary: gcd(5, 57) = 1 for 17, and reading off a prime factorisation for 20.
- **6, 7** are polynomial identities that hold by direct expansion. Item 6 carries the `Cfg` name but is independent of any configuration.
- **5** is a two-line consequence of the single axiom: subtract the flag relations for (P, π) and (Q, π). The configuration is not used, and the content depends entirely on someone supplying a plane datum with the right meaning.
- **1 and clause (b) of 4** quantify over spreads. They hold vacuously for any configuration that has no spreads; the statements do not assert that spreads exist.
- **22**: the side condition p ∈ {2, 3, 5, 7, 19} in the hypothesis is redundant, since by 20 and Lagrange every prime element order in G is already in that list. The theorem itself is not vacuous: it is Cauchy's theorem applied to the stabiliser.
- **8, 10, 11, 12** under the natural-number reading are finite enumerations (true by computation). Under the mod-7 reading they would be false rather than trivial.