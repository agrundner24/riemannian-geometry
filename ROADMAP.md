# Roadmap: Kotschick, *Riemannsche Geometrie* (LMU, SoSe 2024) vs. Mathlib

Gap analysis of the lecture notes (Part 1: §1–§6, pp. 1–31; Part 2: hyperbolic space, volume and
curvature, comparison geometry, pp. C1–C15) against Mathlib `master` as of **2026-12-01**, and
against [ricci-flow-blueprint](https://github.com/korbonits/ricci-flow-blueprint) (state of
2026-09, from its README/CLAUDE.md — not re-verified here).

Legend: ✅ in Mathlib · 🟡 partial · 🧪 in ricci-flow-blueprint, not in Mathlib · ❌ nowhere

## Open work upstream (checked 2026-12-01)

| PR | What | State |
| --- | --- | --- |
| [#45069](https://github.com/leanprover-community/mathlib4/pull/45069) (korbonits) | `CovariantDerivative/Curvature.lean`: `R(X,Y)Z`, antisymmetry, tensoriality in slots 1–2 | open since 2026-10-20, no reviews yet, labelled LLM-generated |
| [#36036](https://github.com/leanprover-community/mathlib4/pull/36036) (grunweg; Massot, Macbeth) | umbrella WIP: Christoffel symbols, curvature, Ehresmann connection, geodesics as integral curves on `TM`, musical isomorphisms, orthonormal frames | draft, being split into PRs |
| [#37932](https://github.com/leanprover-community/mathlib4/pull/37932), [#40038](https://github.com/leanprover-community/mathlib4/pull/40038) (idontgetoutmuch) | Lie group exponential is smooth | draft; **uses an axiom** `contMDiff_flow` for smooth dependence of ODE solutions on initial data |
| [#26413](https://github.com/leanprover-community/mathlib4/pull/26413) | maximal solutions of ODEs | open |
| merged #26392 | ODE solutions are Lipschitz in the initial condition | in Mathlib |

**Smooth (`C^k`) dependence of ODE solutions on initial conditions** (Lee, Thm. 9.12) has no PR.
It is the single missing theorem behind smoothness of `exp_p`, normal coordinates, the Gauss
lemma, Hopf–Rinow and the smoothness of the Lie group exponential. It is pure analysis on normed
spaces (`Mathlib/Analysis/ODE`), no manifolds needed.

## Conventions in the notes (to be matched or documented)

| Object | Kotschick | Notes |
| --- | --- | --- |
| Curvature | `R(X,Y)Z = ∇_X∇_Y Z − ∇_Y∇_X Z − ∇_[X,Y] Z` | Same as Petersen, Lee, blueprint; **opposite sign to do Carmo** |
| Sectional | `K(X,Y) = g(R(X,Y)Y,X) / (g(X,X)g(Y,Y) − g(X,Y)²)` | |
| Ricci tensor | `P(X,Y) = tr(Z ↦ R(Z,X)Y)` | Same as blueprint's `ricci` |
| "Ricci curvature" | `Ric(X) = P(X,X)/(n−1)`, normalised: average of sectional curvatures | Mathlib should define the tensor; the normalised quantity is a derived notion |
| Scalar | `s = tr L`, `P(X,Y) = g(LX,Y)`; `s = Σ_{i≠j} K(Xᵢ,Xⱼ)` | |
| Constant curvature | `g(R(X,Y)Z,T) = −K₀(g(X,Z)g(Y,T) − g(Y,Z)g(X,T))` | Prop. 3, p. 7 |

## §0 Motivation and §1 Geodesics and completeness (pp. 1–7)

| Content | Status | Where / what is missing |
| --- | --- | --- |
| Riemannian metric, length of curves, distance `d`, metric space structure | ✅ | `Riemannian/Basic.lean`, `Riemannian/PathELength.lean` (`riemannianEDist`, `IsRiemannianManifold`) |
| Levi-Civita connection, Koszul formula, uniqueness | ✅ | `VectorBundle/CovariantDerivative/LeviCivita.lean` |
| Torsion, metric compatibility | ✅ | `…/CovariantDerivative/Torsion.lean`, `…/Metric.lean` |
| Smoothness of the Levi-Civita connection | 🧪 | Mathlib says "future PRs"; blueprint `LeviCivitaSmooth.lean` |
| Christoffel symbols `Γᵢⱼᵏ = ½ gᵏˡ(∂ᵢgⱼₗ + ∂ⱼgᵢₗ − ∂ₗgᵢⱼ)` | 🧪 | blueprint has chart Christoffel symbols (`GeodesicODE.lean`), not the `gᵏˡ` formula |
| `D/dt` along a curve: existence and uniqueness (Lemma 1, p. 1) | 🧪 | blueprint `CovariantAlongCurve.lean` |
| Parallel vector fields, parallel transport exists, is unique, preserves `g` | 🧪 | blueprint `ParallelTransport*.lean`, `TransportIsometry.lean`; **Mathlib `Metric.lean` lists this as a TODO** |
| Geodesics: local existence and uniqueness | 🧪 | blueprint `GeodesicODE.lean`, `Exponential.lean` (boundaryless) |
| `exp_p`: definition, `exp_p(tv) = γ_v(t)` | 🧪 | blueprint `Exponential.lean` |
| `exp_p` smooth, local diffeomorphism at `0` | ❌ | **blocker**: smooth dependence of ODE solutions on initial data is not in Mathlib |
| Normal neighbourhoods, Gauss lemma, geodesics locally minimise | ❌ | needs the above |
| Hopf–Rinow | ❌ | needs the above |

## §2 The different notions of curvature (pp. 7–10)

| Content | Status | Where / what is missing |
| --- | --- | --- |
| Curvature tensor `R`, `C^∞(M)`-multilinearity (tensoriality) | 🧪 | blueprint `Curvature.lean`, `CurvaturePointwise.lean` |
| (1) antisymmetry, (2) first Bianchi | 🧪 | blueprint `curvature_antisymm`, `bianchi_first` |
| (3) `g(R(X,Y)Z,T) = −g(R(X,Y)T,Z)`, (4) pair symmetry | 🧪 | blueprint `CurvatureSymm.lean`, `CurvatureOperator.lean` |
| Sectional curvature well-defined on planes | 🧪 | blueprint `Sectional.lean` (`_basis_change`) |
| Lemma 1: sectional curvatures determine `R` (polarisation) | 🟡 | blueprint does the constant-curvature case; general statement not seen |
| Prop. 3: `K ≡ K₀` ⟺ `R = −K₀(g∧g)` | 🧪 | blueprint `ConstantCurvature.lean` |
| Ricci tensor symmetric; scalar curvature; Einstein; Cor. 4 | 🧪 | blueprint `Ricci.lean`, `RicciSymm.lean`, `RicciForm.lean` (no `Einstein` def) |
| dim 3: Ricci determines `R` (Prop. 1, p. 8) | 🟡 | blueprint `CurvatureThree.lean` (in a Ricci eigenbasis) |
| Covariant derivative of tensors, `∇g = 0`, `∇ dvol_g = 0` | 🟡 | Mathlib `derivMetricTensor`; blueprint `BilinDeriv.lean`, `HomBundle.lean`; no volume form on manifolds |
| Prop. 5: second Bianchi | 🧪 | blueprint `Bianchi.lean` |

## §3 Variation of arc length (pp. 10–14)

| Content | Status | Where / what is missing |
| --- | --- | --- |
| Variations `F(s,t)`, symmetry lemma `D/ds ∂ₜF = D/dt ∂ₛF` | ❌ | needs `D/dt` along 2-parameter maps |
| First and second variation formulas | ❌ | |
| Jacobi fields, Jacobi equation | ❌ | |
| Bonnet–Myers | ❌ | needs Hopf–Rinow and second variation |

## §4 Fundamental group and covering spaces (pp. 14–19)

| Content | Status | Where / what is missing |
| --- | --- | --- |
| Covering maps, path and homotopy lifting | ✅ | `Topology/Covering/Basic.lean`, `Topology/Homotopy/Lifting.lean` |
| Lifts from simply connected, locally path-connected spaces | ✅ | `IsCoveringMap.existsUnique_continuousMap_lifts` |
| Fundamental group, simply connected spaces, deck transformations | ✅ | `FundamentalGroupoid/SimplyConnected.lean`, `Topology/Covering/Deck.lean` |
| Universal covering space exists | ❌ | not found in Mathlib |
| Riemannian covering: pull back `g` along a local diffeomorphism | ❌ | |

## §5 Cartan–Hadamard (pp. 19–24)

| Content | Status | Where / what is missing |
| --- | --- | --- |
| Lemma: local isometry from a complete manifold is a covering | ❌ | partly topological; Mathlib has `IsClosedMap.isEvenlyCovered_of_openPartialHomeomorph` |
| Cartan–Hadamard; `π₁` of compact `K ≤ 0` manifolds is infinite | ❌ | needs exp, Jacobi fields, Hopf–Rinow |
| Isometries; `Iso(ℝⁿ)` affine | ✅ | Mazur–Ulam (`IsometryEquiv.toRealAffineIsometryEquiv`) |
| `Iso(Sⁿ) = O(n+1)`; `Iso(M,g)` is a Lie group | ❌ | the first is elementary and self-contained |

## §6 Space forms and Part 2

| Content | Status | Where / what is missing |
| --- | --- | --- |
| `Sⁿ` as a smooth manifold | ✅ | `Instances/Sphere.lean` |
| Round metric on `Sⁿ`, `K ≡ 1` | ❌ | needs induced metric on submanifolds (and Gauss formula) or a direct computation |
| Hyperbolic space `Hⁿ` (half-space model), `K ≡ −1`, completeness, geodesics | ❌ | `UpperHalfPlane` exists only as a complex-analytic object with a metric-space structure |
| Conformal metrics, curvature of `g/F²` | ❌ | |
| Classification: complete, `K ≡ K₀` ⇒ universal cover isometric to `M_K` | ❌ | needs §5 |
| Volume of small balls: `vol B_r(p)/vol B_r^{Euc} = 1 − s(p)r²/(6(n+2)) + …` | ❌ | no Riemannian volume measure in Mathlib |
| `∫_{S^{n−1}} Φ(u,u) du = (1/n) tr Φ · vol(S^{n−1})` | ❌ | self-contained integral identity |
| Riccati comparison theorem (matrix ODE) | ❌ | **self-contained**: linear algebra plus ODE, no manifolds |
| Bishop–Gromov volume comparison; `Ric ≥ 0` ⇒ polynomial growth of `π₁` | ❌ | needs exp, volume, group growth |

## Recommended order of contributions

The critical path for most of the course is **`exp_p` smooth, then normal coordinates and the
Gauss lemma**, blocked on smooth dependence of ODE flows on initial conditions. That is a large,
analysis-heavy project. Until someone does it, these are the pieces that are both in the course
and reachable:

1. **Lie bracket: negation and cyclic Jacobi** — this repo, ready to PR.
2. **Curvature tensor** (§2): the definition is already PR #45069 (korbonits), and #36036 has a
   second draft. Do not write a third. Instead: review #45069, and coordinate with its author on
   the follow-ups (first Bianchi needs the cyclic Jacobi identity from item 1).
3. **Curvature symmetries and sectional curvature** (§2 (3), (4), Lemma 1, Prop. 3).
4. **Ricci and scalar curvature, Einstein metrics** (§2, Cor. 4).
5. **Covariant derivative along curves and parallel transport** (§1): high value, since Mathlib
   lists it as a TODO; port from the blueprint in small PRs.
6. Self-contained side projects, which need no manifold infrastructure:
   - the **Riccati comparison theorem** (Part 2);
   - **`Iso(Sⁿ) = O(n+1)`** for the round sphere as a metric space (§5);
   - the sphere-integral identity `∫ Φ(u,u) = (1/n) tr Φ · vol(S^{n−1})` (Part 2).
