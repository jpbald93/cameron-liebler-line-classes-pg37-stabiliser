### Referee Report

Overall, the framing, Lean-scope disclosures, and honesty about the conditional nature of the computer-assisted results are unusually clear and well-disciplined. The Lean section does not overclaim, and I found no false mathematical statements (including with respect to trivial classes, which are handled accurately in Theorems 1.1–1.2 and §1.1, and Proposition 9.1, whose proof is sound).

However, there are several structural and verification gaps that must be resolved before publication.

---

### Table of Findings

| Location | Severity | What is wrong | Why | Suggested fix |
|---|---|---|---|---|
| Header metadata; §§1.2, 1.3, 10 | **BLOCKER** | The Lean repository, `VERIFICATION.md`, `STATEMENT_SHEET.md`, `CLAIMS.md`, and `cl7-supplement.zip` are listed as "pending" publication. | A computer-assisted paper without independently checkable certificates (§8) cannot be accepted or refereed in full without permanent, accessible archival of its code, logs, and statement sheet. | Deposit the repository and computational archive in a permanent repository (e.g. Zenodo or the journal's supplementary archive) with a fixed DOI/checksum before final acceptance, and remove the "pending" notice. |
| §1.3; §8 (para. 1 & item 1); §10 | **MAJOR** | Broken cross-references to missing verification details: §1.3 cites "The appendix" for checks against known classes, independent re-implementations, and computational details; §8 cites §10 for per-program tests on known solutions and for an independently written third implementation of the orbit models. None of these appear in §10, and there is no appendix. | The trust argument in §8 relies on independent re-implementation and positive-instance tests that are currently absent from the manuscript. | Either restore the appendix or add the missing summary of (i) positive-instance tests for every program and (ii) the independent third implementation of the §3 orbit models into §10, and align the references in §1.3 and §8. |
| §10 (Verification table, "not re-run here") | **MAJOR** | The §10 verification battery did not re-run the core infeasibility computations that actually establish Theorems 1.1 and 1.2 (the $x=24$ forms search, full local tables, orbit-list enumeration, type-counting/planar-model sweeps, and grid model), partly because `pynauty` was unavailable. | §10 is honest about this omission, which is commendable, but without certificates (§8) a verification section that only re-runs the 1–2 s §7.1 case split and $x=25$ sanity checks leaves the main claims unverified in the clean-room check. The omitted runs total only a few CPU hours. | Install `pynauty` on at least one verification machine and execute a complete clean-room reproduction of the full computational pipeline (including the $x=24$ search, local tables, orbit-list enumeration, and sweeps), recording the timings and verdicts in §10. |
| §8 ("The steps that carry Theorem 1.1 for $x=24$") | **MAJOR** | The dependency summary in §8 only accounts for Theorem 1.1 at $x=24$, omitting $x=18, 21$ and omitting Theorem 1.2 entirely. | §8 is the paper's trust-boundary section; leaving out $x=18, 21$ and Theorem 1.2 makes the conditional-status accounting incomplete. | Explicitly state the computational dependencies for Theorem 1.1 across all three parameters $x \in \{18, 21, 24\}$ and for Theorem 1.2 (which relies on step 1, the §3 orbit models). |
| §1.1 (para. 2) | **MINOR** | The text refers to "(2)" ("and (2) then leaves $x\in\{8,9,10,13,16,17,18,21,24,25\}$"), but the two displayed equations in §1.1 are unnumbered. | Dangling equation reference. | Number the two displayed equations in §1.1 as `(1)` and `(2)` (or refer to "the modular equality" by name). |
| §1.2 (para. 2) | **NIT** | `CL7/Count.lean:109` is described as "(the point-weight criterion of Lemma 2.1)", omitting "sufficiency half of" (which is stated in para. 1). | Minor precision slip; could be misread as formalising both directions of Lemma 2.1. | Change to "(the sufficiency half of the point-weight criterion of Lemma 2.1)". |
| Before §10 | **NIT** | Stray `#` heading marker immediately before `## 10. Verification`. | Formatting artifact. | Delete the stray `#`. |

---

### Verdict

**Major revision (conditional on archival and full clean-room reproduction).**

The mathematical framing, prior-art survey, and Lean-scope disclosures are strong and honest. There are no mathematical blockers in the excerpted sections. However, the manuscript is not yet ready for publication because the computational archive is unpublished, key verification evidence cited in §1.3 and §8 is missing from §10, and the §10 verification did not re-run the core infeasibility searches.

---

### Three Most Important Fixes

1. **Publish and pin the archive and repository:** Make `cl7-supplement.zip`, the Lean repository (`63dea16`), `VERIFICATION.md`, `STATEMENT_SHEET.md`, and `CLAIMS.md` permanently accessible for refereeing and archival.
2. **Complete the clean-room reproduction in §10:** Install `pynauty` and re-run the omitted core computations (orbit-list enumeration, local tables, $x=24$ forms search, and the §§4–6 sweeps) rather than only the $x=25$ sanity checks and §7.1 case split.
3. **Repair the §1.3 / §8 / §10 accounting:** Include the missing per-program positive-instance tests and the independent third implementation of the §3 orbit models in §10 (or a restored appendix), and expand §8 to cover Theorem 1.1 for $x \in \{18, 21\}$ and Theorem 1.2 alongside $x=24$.