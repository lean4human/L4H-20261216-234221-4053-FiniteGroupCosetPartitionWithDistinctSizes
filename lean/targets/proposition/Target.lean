import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (G : Type*) (_ : Group G) (_ : Finite G) (k : ℕ),
    2 ≤ k ∧
      ∃ (H : Fin k → Subgroup G) (a : Fin k → G),
        (∀ x : G, ∃! i : Fin k, (a i)⁻¹ * x ∈ H i) ∧
        Pairwise (fun i j : Fin k =>
          Nat.card {x : G // (a i)⁻¹ * x ∈ H i} ≠
          Nat.card {x : G // (a j)⁻¹ * x ∈ H j})
