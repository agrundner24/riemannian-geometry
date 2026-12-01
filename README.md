# riemannian-geometry

Riemannian geometry in Lean 4 / Mathlib, developed **for upstreaming to Mathlib**.

Everything here is written to Mathlib's standards (naming, docstrings, linters, generality) so
that moving a file upstream is mostly copying it. Code leaves this repository as soon as it is
merged into Mathlib.

## Layout

Files mirror the Mathlib file they are destined for:

```
RiemannianGeometry/Mathlib/<path in Mathlib>.lean
```

For example, `RiemannianGeometry/Mathlib/Geometry/Manifold/VectorField/LieBracket.lean` holds
additions to `Mathlib/Geometry/Manifold/VectorField/LieBracket.lean`. Each file's header names
its upstream target(s).

## Status

| Content | File | Status |
| --- | --- | --- |
| `[V, -W] = -[V, W]` (vector spaces and manifolds) | `…/VectorField/LieBracket.lean` | proved; to be PR'd |
| Jacobi identity, cyclic form `[U,[V,W]] + [V,[W,U]] + [W,[U,V]] = 0` | `…/VectorField/LieBracket.lean` | proved; to be PR'd |

Planned next: the curvature tensor of a covariant derivative
(`Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature.lean`): definition,
antisymmetry, tensoriality, first Bianchi identity.

## Relation to other projects

- [ricci-flow-blueprint](https://github.com/korbonits/ricci-flow-blueprint) develops much of
  the curvature theory towards Ricci flow. Where we adapt material from it we say so in the file
  header (it is Apache 2.0 licensed).
- Coordinate with the Mathlib differential geometry community on the Lean Zulip
  (`#differential geometry`) before starting a larger development.

## Upstreaming workflow

1. Develop and stabilise a small, coherent piece here (one idea per PR, ideally < 200 lines).
2. Fork `mathlib4`, copy the declarations into the target file, adapt to `master`, open a PR.
3. Once merged, delete the declarations here and bump Mathlib.

## Building

On Levante (old glibc, see `env.sh`):

```bash
source env.sh
lake exe cache get   # once: download prebuilt Mathlib
lake build
```

Elsewhere, `lake exe cache get && lake build` suffices.

Pinned: Lean `v4.37.0-rc1`, Mathlib `v4.37.0-rc1`.

## License

Apache 2.0, the same as Mathlib.
