# PIN — the Lean development of Paper CL7

| field | value |
|---|---|
| commit | `63dea16` |
| repository | this repository; the tree at `63dea16` is the pin |
| Lean | `leanprover/lean4:v4.33.1` |
| Mathlib | `0df444a360` (`../paperN/.lake/packages/mathlib` on both machines) |
| modules | `CL7/Basic.lean`, `CL7/Count.lean`, `CL7/Identities.lean`, `CL7/Forms.lean`, `CL7/Modular.lean`, `CL7/Main.lean` + root `CL7.lean` |
| lines | 503 by `wc -l` (497 in the six modules, 6 in the root target) |
| declarations | 22 headline (all in `checks/Axioms.lean`), 27 theorems total including the structural lemmas |
| axioms | `[propext, Classical.choice, Quot.sound]` or a subset, per declaration |
| gate | `./gate.sh` → `PASS (22 declarations, standard axioms only, 5/5 tampered)` on jack and on john |
| `lake build` | `Build completed successfully (8713 jobs).` |

The first commit of this repository is the Lean tree `e4d8ded`; `63dea16` adds the linter-clean tree
with the ablation and contradiction probes. The later commits add the paper, the verification record and
the review reports only. `git ls-files -s 63dea16` pins the sources the axiom print was taken on, and
`REPORT_COMPLETION.md` lists their SHA-256.

`lakefile.toml` as committed carries a local `path` dependency for Mathlib, the checkout the development
ran on. On another machine, replace the `[[require]]` block with the git pin:

    [[require]]
    name = "mathlib"
    git = "https://github.com/leanprover-community/mathlib4"
    rev = "0df444a360eaa60ab8c11dca51a86af692955474"

The paper's title-page note and §8 cite this pin as `63dea16`; the tree at that commit is the one the
paper describes.
