# riemannian-geometry — working notes

Goal: Riemannian geometry contributions **to Mathlib**. This repo is a staging area; see README.

## Rules

- Mathlib style throughout: naming conventions, a docstring on every main declaration, a module
  docstring per file naming the upstream target, `autoImplicit = false`, no `sorry`.
- `lake build` must be warning-free (CI runs `--wfail`; Mathlib's linter set is on).
- Layout mirrors Mathlib: `RiemannianGeometry/Mathlib/<Mathlib path>.lean`.
- State lemmas in the generality Mathlib would want (`𝕜`, manifolds with corners, `minSmoothness`),
  not just `ℝ`/boundaryless, unless the math needs it.
- Prefer stating results with no hypothesis Mathlib reviewers would see as avoidable.
- Before writing anything, check current Mathlib `master` doesn't have it already.
- Material adapted from ricci-flow-blueprint (`../ricci-flow-blueprint`) must be credited in the
  file header.

## Environment (Levante)

- `source env.sh` first (shared elan in `/work/bd1179/b309170/.elan`; GCC workaround for glibc 2.28,
  needed only for building executables such as Mathlib's `cache`).
- Use targeted imports, never `import Mathlib`: loading all of Mathlib from Lustre takes > 15 min.
- Single file check: `lake env lean RiemannianGeometry/....lean`.
