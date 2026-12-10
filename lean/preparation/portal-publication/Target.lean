import Mathlib.Combinatorics.SimpleGraph.AdjMatrix

open SimpleGraph Matrix

/-- Akbari, Elahimanesh and Miraftab, arXiv:2512.24864v1, §5, item 2. -/
def wishpool_target_prop : Prop :=
  ∃ n : ℕ, ∃ H K : SimpleGraph (Fin n),
    ∃ (dH : DecidableRel H.Adj) (dK : DecidableRel K.Adj),
      letI : DecidableRel H.Adj := dH
      letI : DecidableRel K.Adj := dK
      H.adjMatrix ℤ * K.adjMatrix ℤ = (Matrix.of 1 - 1) ∧
      (¬ ∀ i j, ∃ e : H ≃g H, e i = j) ∧
      (¬ ∀ i j, ∃ e : K ≃g K, e i = j)
