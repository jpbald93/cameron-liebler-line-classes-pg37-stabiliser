# Claims, programs and logs

Section, lemma and table numbers refer to the revised `paper/main.pdf`. Programs are in `code/` (Python, run from a directory that contains the
`code/*.py` files, as `scripts/*.sh` do) and `code/forms/` (C and Python for Section 7). Logs are in `logs/`.
"Seed 2" means the infeasibility was rerun with a second CP-SAT random seed.

| Claim (section) | Program | Log |
|---|---|---|
| Rank of the incidence matrix mod 7 is 316 (Lemma 2.2) | `sextic.py` (`rank_mod`), `scripts/quick_check.sh`; independently `independent/check_basic.py`; Hamada's formula `independent/hamada.py` | quick check output; `logs/independent/check_basic.log`, `hamada.log` |
| Pattern identity (I4): derivation in §2.1; holds on all lines of the known classes, q = 3, 5, 7 | `test_pattern.py`, `test_pattern2.py`, `pattern.py`; independently `independent/check_identities.py` | `logs/independent/check_identities.log` |
| Star identity (I5) | `test_starquad.py` | — |
| Table 3.1, orders 19, 5, 7 (orbit model) | `feas7c.py` (`run7.py`) | `run_all.log` |
| Table 3.1, third (independent) implementation; line orbits and fixed lines of all 12 classes; \|PGL(4,7)\| (App. B) | `independent/orbit_model.py`, `independent/check_basic.py` | `logs/independent/orbit_model*.log`, `check_basic.log` |
| Second model for the same rows | `feas7b.py`, `feas7.py` | `cross.log`, `cross2.log` |
| x = 25, type (3,1): 1895 classes, six up to collineation, stabiliser orders and point characters (Sec. 3) | `enum25b.py`, `classify.py` | `enum_J3.log`, `cls_J3.log`, `enum25.log` |
| Validation on q = 3, 5 and on known q = 7 classes (App. A) | `validate.py`, `validate2.py`, `validate3.py`, `nmodel.py` | — (rerun: minutes) |
| Stage 1: order 3 type (2,2) infeasible; g^2 = -1 infeasible (Secs. 5, 6) | `run_stage1.py`, `stage1.py` | `stage1_confirm.log` |
| 804 = number of orbits of the normaliser (PGL(2,7) x C2) on all 2^18 fixed-line assignments (Sec. 5) | `independent/burnside804.py` | `logs/independent/burnside804.log` |
| Order 3 type (2,1,1): 804 assignments all refuted for x = 18, 21, 24; 8 survive for x = 25 (Sec. 5) | `plan211.py`, `all211.py`, `planarEP.py` | `all211_18.log`, `all211_21.log`, `all211_24.log`, `all211_25.log` |
| Planar model accepts real data of known classes (64 cases) (App. A) | `valEP.py`, `val211.py`, `val211b.py` | `valEP.log`, `val211.log`, `val211b.log` |
| Order 3 homology: type counting infeasible for all pairs (Sec. 5) | `tc_sweep.py`, `typecount3.py` | `tc_sweep.log` |
| Order 3 homology: planar model (Sec. 5) | `planar2_run.py`, `homplanar2.py` | `planar2_all.log`, `planar2_x24.log`, `planar2_x24b.log` |
| Order 2 type (2,2): 400 cases, Stage 1 + point-weight model (Sec. 6) | `run22b.py`, `r22_equiv.py`, `n22.py` | `r22h_18.log`, `r22h_21.log`, `r22h_24.log`, `n22_*.log` |
| Order 2 type (2,2): grid model, all 400 cases infeasible for x = 24, 32 left for x = 25 (Sec. 6) | `grid22.py`, `all22.py` | `all22_24.log`, `all22_25.log`, `all22_18.log`, `all22_21.log` |
| Grid model accepts the known classes (App. A) | `valgrid22.py` | `valgrid22.log` |
| Involution homologies: type counting verdicts for x = 18, 21, 24 (Sec. 6) | `tc_sweep.py`, `typecount3.py` | `tc_sweep.log`, `tc_seed_checks.log` (seed 2) |
| x = 18, (9,9): the planar solution is infeasible in the full model (stage 2) (Sec. 6) | `pipe_hom.py`, `stage2_hom.py` | `pipe_2_18_9_9.log`, `stage2_18_9_9.log` |
| Plane check, (18,38) and (22,34) infeasible (Sec. 6) | `fastplane.py`, `planecheck.py`, `c/planechk.c` | `fp_24_18_38.log`, `fp_24_22_34.log`, `fp2_*.log` |
| C plane check agrees with CP-SAT on 1176 configurations; accepts all real configurations (App. A) | `valfast.py`, `valfast25.py`, `valdual25.py` | `valfast.log`, `valfast25.log`, `valdual25.log` |
| Known x = 25 classes have homologies (21,28), (29,36) and duals; type counting feasible there (App. A) | `hom25.py`, `autcheck.py`, `aut2.py` | `hom25.log`, `autcheck.log`, `aut2.log` |
| Orbit numbers for k <= 12, independently (App. B) | `independent/ksubsets.py` | `logs/independent/ksubsets.log` |
| Orbit lists of k-subsets of PG(2,7), k <= 15, and the k = 16 extension check (Sec. 4.3, 6) | `orbenum.py`, `orbenum2.py`, `orbenum3.py`, `leafcheck.py`, `p2drive.py` | `orbenum9.log`, `orbenum13.log`, `orbenum14.log`, `orbenum15.log`, `leaf14.log`, `leaf15.log`, `leaf16.log`, `p2drive_*.log` |
| (26,30): plane check keeps 6458 / 185060 and 7414 / 183464; combined program undecided (Sec. 7) | `fastplane.py`, `combo.py`, `combo_mip.py` | `fp_24_26_30.log`, `fp_24_30_26.log`, `combo_24_26_30.log`, `mip*.log` |
| Combined program feasible for x = 25, (21,28) (App. A) | `combo.py` | `combo_25_21_28.log`, `fp_25_21_28.log` |
| Case split: 8 subcases infeasible, seed 2 (Sec. 7.1) | `combo.py -sub=...`, `subcases.sh` | `subcases_24_26_30.log`, `subcases_recheck.log` |
| Case split: the same 8 subcases infeasible with SCIP 10; positive control feasible (Sec. 7.1) | `code/combo_export.py`, `independent/cpsat_to_scip.py`, `independent/scip_subcases.sh` | `scip_subcases.log`, `pos25_solve.log` |
| Lemma 7.1 (forms) checked on the known classes | `valforms25.py`, `code/forms/bdforms.py` | quick check output |
| Local tables Phi: 618709 / 357073 / 90634 entries for (26,30), 672228 / 357852 / 94395 for (30,26); 25254188 and 27089100 full (Sec. 7.3) | `forms/phig.c`, `forms/srfilter.py`, `forms/phi_prune2.py`, `forms/gen_full.c` | `scripts/run_forms_x24.sh tables`; shipped tables `data/phi24pr.txt.gz`, `data/phi24dpr.txt.gz` |
| Pruned tables give exactly the 6458 / 7414 plane-checked configurations (Sec. 7.3) | `forms/phi_configs.py`, `forms/phi_prune2.py` | output of `phi_prune2.py` |
| Seeds: 90 -> 20 orbits, 18 -> 3 orbits (Sec. 7.4) | `forms/seedorbits.py` | `data/seeds24_L7.txt`, `data/seeds24d_L1.txt` |
| Tables contain all 57 restrictions of the known classes, (21,28) and (28,21) (Sec. 7.5) | `forms/bdforms.py` | quick check output |
| Validation search x = 25: 35 classes, all verified; point characters (Sec. 7.5) | `forms/tri4.c`, `forms/verify_sol.py`, `forms/classify_sols.py` | `logs/forms/s25L7.out`, `s25L7.err`, `ver25.txt`; rerun with counters `logs/forms/s25_rerun.out`, `s25_rerun.err` |
| Completeness on x = 25: 305 (class, homology) pairs with (s,t) = (21,28) in the known classes and duals, all with an L7 line, all found (Sec. 7.5) | `independent/complete25.py` | `logs/independent/complete25.log` |
| Forced run recovers Bruen-Drudge among 6 classes (Sec. 7.5) | `forms/tri4.c` (`FORCE=`), `data/bd25_forms.txt` | `logs/forms/v25d.out`, `v25d.err` |
| Theorem 7.3: x = 24, 453367174 triangles, no solution (Sec. 7.6) | `forms/tri4.c` | original run: `logs/forms/s24L7.err` (seeds 0-11), `s24L7b.err` (12-18), `s24L7c.err` (19), `s24dL1.err` (dual seeds 0-2); rerun with the corrected survivor and DFS counters: `logs/forms/s24_rerun_*.err`, `s24d_rerun.err`; the `.out` files are empty |
| Proposition 7.5 (order at most 2) | proof in the paper | — |
| Lemmas 4.2 (plane check), 6.1 ((2,2) parity), 7.3 (symmetry reductions) | proofs in the paper | — |
| Kernel = forms of degree p-1 for all primes p < 200 (Sec. 9) | `independent/hamada.py` | `logs/independent/hamada.log` |
| A pure ILP form of Lemma 7.1 is not a usable check (CP-SAT finds no x = 25 solution in 15 min) (Sec. 8) | `independent/forms_ilp.py` | `logs/independent/forms_ilp_25.log` |

Scripts not listed here were exploratory (earlier relaxations, experiments that did not decide anything) and no claim
depends on them.
