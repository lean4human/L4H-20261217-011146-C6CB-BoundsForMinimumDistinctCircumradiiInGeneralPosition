import Mathlib

open EuclideanGeometry

def wishpool_target_prop : Prop :=
  let generalPosition (P : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
    (∀ T ⊆ (P : Set _), T.ncard = 3 → ¬ Collinear ℝ T) ∧
      (∀ T ⊆ (P : Set _), T.ncard = 4 → ¬ Cospherical T)
  let numRadii (P : Finset (EuclideanSpace ℝ (Fin 2))) : ℕ :=
    ((fun s : Sphere (EuclideanSpace ℝ (Fin 2)) => s.radius) ''
      {s : Sphere (EuclideanSpace ℝ (Fin 2)) | 3 ≤ {p ∈ (P : Set _) | p ∈ s}.ncard}).ncard
  let h (n : ℕ) : ℕ :=
    sInf {k : ℕ | ∃ P : Finset (EuclideanSpace ℝ (Fin 2)),
      P.card = n ∧ generalPosition P ∧ numRadii P = k}
  ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 5 ≤ n →
    n / 2 ≤ h n ∧ (h n : ℝ) ≤ (n : ℝ) ^ 2 * Real.exp (C * Real.sqrt (Real.log (n : ℝ)))
