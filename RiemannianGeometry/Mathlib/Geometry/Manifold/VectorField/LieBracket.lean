/-
Copyright (c) 2026 Arthur Grundner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Arthur Grundner
-/
module

public import Mathlib.Geometry.Manifold.VectorField.LieBracket

/-!
# Lie brackets of vector fields: negation and the cyclic Jacobi identity

Upstream targets:
* `Mathlib/Analysis/Calculus/VectorField.lean` (the vector space lemmas), and
* `Mathlib/Geometry/Manifold/VectorField/LieBracket.lean` (the manifold lemmas).

## Main results

* `VectorField.lieBracketWithin_neg_right`, `VectorField.mlieBracketWithin_neg_right` and
  variants: `[V, -W] = -[V, W]`, and likewise in the left slot. These need no differentiability,
  only unique differentiability of the set (automatic on `univ`).
* `VectorField.jacobi_mlieBracket_apply`: the Jacobi identity in cyclic form
  `[U, [V, W]] + [V, [W, U]] + [W, [U, V]] = 0`. Mathlib has the Leibniz form
  `[U, [V, W]] = [[U, V], W] + [V, [U, W]]` (`VectorField.leibniz_identity_mlieBracket_apply`);
  the cyclic form is the one used to prove the first Bianchi identity.
-/

public section

open Set
open scoped Manifold ContDiff

namespace VectorField

section VectorSpace

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {V W : E → E} {s : Set E} {x : E}

lemma lieBracketWithin_neg_right (hs : UniqueDiffWithinAt 𝕜 s x) :
    lieBracketWithin 𝕜 V (-W) s x = -lieBracketWithin 𝕜 V W s x := by
  simp only [lieBracketWithin, fderivWithin_neg hs, Pi.neg_apply, map_neg, neg_apply]
  abel

lemma lieBracketWithin_neg_left (hs : UniqueDiffWithinAt 𝕜 s x) :
    lieBracketWithin 𝕜 (-V) W s x = -lieBracketWithin 𝕜 V W s x := by
  rw [lieBracketWithin_swap, Pi.neg_apply, lieBracketWithin_neg_right hs,
    lieBracketWithin_swap, Pi.neg_apply, neg_neg]

lemma lieBracket_neg_right : lieBracket 𝕜 V (-W) x = -lieBracket 𝕜 V W x := by
  simp only [← lieBracketWithin_univ]
  exact lieBracketWithin_neg_right uniqueDiffWithinAt_univ

lemma lieBracket_neg_left : lieBracket 𝕜 (-V) W x = -lieBracket 𝕜 V W x := by
  simp only [← lieBracketWithin_univ]
  exact lieBracketWithin_neg_left uniqueDiffWithinAt_univ

end VectorSpace

section Manifold

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {H : Type*} [TopologicalSpace H] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {s : Set M} {x : M}

section Neg

variable {V W : Π (x : M), TangentSpace I x}

set_option backward.isDefEq.respectTransparency false in
lemma mlieBracketWithin_neg_left (hs : UniqueMDiffAt[s] x) :
    mlieBracketWithin I (-V) W s x = -mlieBracketWithin I V W s x := by
  simp only [mlieBracketWithin_apply]
  rw [← map_neg, mpullbackWithin_neg,
    lieBracketWithin_neg_left (uniqueMDiffWithinAt_iff_inter_range.1 hs)]

lemma mlieBracketWithin_neg_right (hs : UniqueMDiffAt[s] x) :
    mlieBracketWithin I V (-W) s x = -mlieBracketWithin I V W s x := by
  rw [mlieBracketWithin_swap, Pi.neg_apply, mlieBracketWithin_neg_left hs,
    mlieBracketWithin_swap (V := W) (W := V), Pi.neg_apply, neg_neg]

lemma mlieBracket_neg_right : mlieBracket I V (-W) x = -mlieBracket I V W x := by
  simp only [← mlieBracketWithin_univ]
  exact mlieBracketWithin_neg_right (uniqueMDiffWithinAt_univ I)

lemma mlieBracket_neg_left : mlieBracket I (-V) W x = -mlieBracket I V W x := by
  simp only [← mlieBracketWithin_univ]
  exact mlieBracketWithin_neg_left (uniqueMDiffWithinAt_univ I)

end Neg

section Jacobi

variable [IsManifold I (minSmoothness 𝕜 3) M] [CompleteSpace E]

/-- The Lie bracket of vector fields in manifolds satisfies the Jacobi identity
`[U, [V, W]] + [V, [W, U]] + [W, [U, V]] = 0`, within a set. For the equivalent Leibniz form,
see `leibniz_identity_mlieBracketWithin_apply`. -/
theorem jacobi_mlieBracketWithin_apply
    {U V W : Π (x : M), TangentSpace I x}
    (hs : UniqueMDiff[s]) (h's : x ∈ closure (interior s)) (hx : x ∈ s)
    (hU : CMDiffAt[s] (minSmoothness 𝕜 2) (T% U) x)
    (hV : CMDiffAt[s] (minSmoothness 𝕜 2) (T% V) x)
    (hW : CMDiffAt[s] (minSmoothness 𝕜 2) (T% W) x) :
    mlieBracketWithin I U (mlieBracketWithin I V W s) s x
      + mlieBracketWithin I V (mlieBracketWithin I W U s) s x
      + mlieBracketWithin I W (mlieBracketWithin I U V s) s x = 0 := by
  rw [leibniz_identity_mlieBracketWithin_apply hs h's hx hU hV hW,
    mlieBracketWithin_swap_apply (V := mlieBracketWithin I U V s) (W := W),
    mlieBracketWithin_swap (V := U) (W := W), mlieBracketWithin_neg_right (hs x hx)]
  abel

/-- The Lie bracket of vector fields in manifolds satisfies the Jacobi identity
`[U, [V, W]] + [V, [W, U]] + [W, [U, V]] = 0`. For the equivalent Leibniz form,
see `leibniz_identity_mlieBracket_apply`. -/
theorem jacobi_mlieBracket_apply
    {U V W : Π (x : M), TangentSpace I x}
    (hU : CMDiffAt (minSmoothness 𝕜 2) (T% U) x)
    (hV : CMDiffAt (minSmoothness 𝕜 2) (T% V) x)
    (hW : CMDiffAt (minSmoothness 𝕜 2) (T% W) x) :
    mlieBracket I U (mlieBracket I V W) x + mlieBracket I V (mlieBracket I W U) x
      + mlieBracket I W (mlieBracket I U V) x = 0 := by
  simp only [← mlieBracketWithin_univ, ← contMDiffWithinAt_univ] at hU hV hW ⊢
  exact jacobi_mlieBracketWithin_apply uniqueMDiffOn_univ (by simp) (mem_univ _) hU hV hW

/-- The Lie bracket of vector fields in manifolds satisfies the Jacobi identity
`[U, [V, W]] + [V, [W, U]] + [W, [U, V]] = 0`. For the equivalent Leibniz form,
see `leibniz_identity_mlieBracket`. -/
theorem jacobi_mlieBracket
    {U V W : Π (x : M), TangentSpace I x}
    (hU : CMDiff (minSmoothness 𝕜 2) (T% U))
    (hV : CMDiff (minSmoothness 𝕜 2) (T% V))
    (hW : CMDiff (minSmoothness 𝕜 2) (T% W)) :
    mlieBracket I U (mlieBracket I V W) + mlieBracket I V (mlieBracket I W U)
      + mlieBracket I W (mlieBracket I U V) = 0 := by
  ext x
  exact jacobi_mlieBracket_apply (hU x) (hV x) (hW x)

end Jacobi

end Manifold

end VectorField
