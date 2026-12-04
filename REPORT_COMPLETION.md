# CL7 Lean development — completion receipt (2026-12-03)

Machine: jack `jackagent@100.72.132.55`, tree `~/paperCL7` (package `CL7`, Lean 4.33.1,
Mathlib `0df444a360` at `~/paperN/.lake/packages/mathlib`); rebuilt on john (arm64 macOS).

Result: the counting core, the point-weight criterion, the pattern and star identities, the mod-7 form
counts, the divisibility steps and the prime-order reduction, in Lean 4 with Mathlib, with no
`sorry`/`admit`/`native_decide` under `CL7/`.

- `lake build`: `Build completed successfully (8713 jobs).`
- `./gate.sh`: `PASS (22 declarations, standard axioms only, 5/5 tampered)` on both machines.
- modules: six files under `CL7/` plus the root `CL7.lean`, 503 lines, 22 headline declarations,
  27 theorems in all including the structural lemmas.

## sha256 of the tree at the pin `63dea16`

```
83d18a9c6795e38ed6dffc3828ce126d7ba72e7e0dcb2a6e32d1e45a2e9981c7  .gitignore
85a3556e64a0b4495b2b1b8933145a3c8dfdb8bdbe0e782fb2797eaccd4be51e  CL7.lean
53a45ba9893bd8fade4e404ada68f73d0aaccffb4715431f0e1a346c8ecadd06  CL7/Basic.lean
fd96272827574049e840af58fbcef3f98f082e8e8de32da42246f47aee1fe3d1  CL7/Count.lean
b41b36d9fb330b5f93e6b046505eabcc7cb3eac1fb802c9d5e0b558f7647bcff  CL7/Forms.lean
e085bd14b5b7652b95a78912c5899e71a6696799011a9916821b1bfe25d4bbe0  CL7/Identities.lean
26e21da338c2ceceb14c9ec515047d94bab9c09cb2e7f1de6d13ca37e0a72b2e  CL7/Main.lean
2f2014b3705c29d2561606227e652f1392ebfea08dea607829cdcb18a5aa8378  CL7/Modular.lean
689abfbd01aedbea68fc94e196961306f7b7df945e84b10fa249bf6846c23b28  checks/Axioms.lean
ca9b29b700497eb4cb52b7293097e7e1df36f39837fbcd829e72f7b17e4a3d79  checks/SIGNATURES.txt
f03637c15c3023d1127f0f7e2cb1422a70cdb29369e759ff1a6281dbee1a6144  gate.sh
1e737bb6a89a21136a0fa665e6b24ebbb8571d699c353df53abf13c7c3dd3c17  lake-manifest.json
88a1bfda8fffff202f06332edf29e092c046b425df8e2d15aa91451a1183336d  lakefile.toml
3aac669c7a910ec2389f4e4f921b605adf6ebf2d1e0c9b9cd0be4d33f3f5db71  lean-toolchain
c979e1c81cc4f592bb8f517f5c9ea2e3812da1f3f0ccd9a498af58e168cce599  tests/ablation.lean
348de25c125b23e54fd00144fda9ad9fa082f22d901ed9fa5f5b68f0396cd1ba  tests/contradiction.lean
805428a2465b68b16684b03524cc065156a070ddd85e7d5a96f1c983c8672525  tests/tamper/t1_arithmetic.lean
c5f6c222b6d931e9921616d3d94b6b2c28e2a25a9ad962d2b90a8ecefc2c7ced  tests/tamper/t2_count.lean
f37ace2b70c4d1245e92144ab631dfff2c9645d3343e229f6ade1b9011c66240  tests/tamper/t3_hypothesis.lean
6049e4a99a44cbb1104620f1a474ff8a5a53b210147033858c25e7ae51dc97ba  tests/tamper/t4_pointweight.lean
28d24def908d71e7b4b63691340050ff623a1658dd212ed7caa67c301e2b4393  tests/tamper/t5_contradiction.lean
```

The later commits of this repository add the paper, the verification record and the review reports;
they change no file above. `git ls-files -s 63dea16` reproduces these bytes.

## Axiom print

```
'CL7.Cfg.spread_meet' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.Cfg.class_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.Cfg.star_sum_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.Cfg.pointWeight_criterion' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.Cfg.n_congruent_mod_eight' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.Cfg.star_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.Cfg.pattern_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.sextic_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.kernel_dim' depends on axioms: [propext]
'CL7.ternary_deg6' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.ternary_deg4' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.ternary_deg2' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.ternary_total' depends on axioms: [propext]
'CL7.sum_pow_seven' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.sum_pow_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.fixed_line_congruence' depends on axioms: [propext]
'CL7.five_dvd_of_dvd' depends on axioms: [propext, Quot.sound]
'CL7.type4_excludes' depends on axioms: [propext, Quot.sound]
'CL7.pgl_order' depends on axioms: [propext]
'CL7.prime_dvd_pgl_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.stabiliser_compl' depends on axioms: [propext, Classical.choice, Quot.sound]
'CL7.stabiliser_trivial_of_prime_free' depends on axioms: [propext, Classical.choice, Quot.sound]
```
