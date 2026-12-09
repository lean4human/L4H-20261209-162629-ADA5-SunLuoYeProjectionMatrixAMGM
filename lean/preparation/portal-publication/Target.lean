import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Algebra.Star.StarProjection

open Matrix
open scoped BigOperators

noncomputable def projectionAMGMMean {n N : ℕ} (P : Fin n → Matrix (Fin N) (Fin N) ℝ) :=
  ((n : ℝ)⁻¹) • ∑ i, P i

noncomputable def projectionAMGMPermutationAverage {n N : ℕ}
    (P : Fin n → Matrix (Fin N) (Fin N) ℝ) :=
  ((n.factorial : ℝ)⁻¹) • ∑ σ : Equiv.Perm (Fin n),
    (List.ofFn (fun k => P (σ k))).reverse.prod

/-- Sun–Luo–Ye, arXiv:1503.06387v3, Conjecture 3.1, equation (37). -/
def wishpool_target_prop : Prop :=
  ∀ (n N : ℕ) (P : Fin n → Matrix (Fin N) (Fin N) ℝ),
    1 ≤ n → (∀ i, (P i)ᵀ = P i ∧ P i * P i = P i) →
      (projectionAMGMMean P ^ n - projectionAMGMPermutationAverage P).PosSemidef
