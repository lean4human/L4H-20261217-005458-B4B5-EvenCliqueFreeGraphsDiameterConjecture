import Mathlib

/-- Erdős, Pach, Pollack, and Tuza (1989), Conjecture (i).
For a finite connected graph, bounding every pairwise distance bounds the diameter. -/
def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ r d : ℕ, 2 ≤ r → 2 ≤ d → (r - 1) * (3 * r + 2) ∣ d →
      ∃ C : ℝ, 0 ≤ C ∧
        ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
          G.Connected → G.minDegree = d → G.CliqueFree (2 * r) →
            ∀ u v : Fin n,
              (G.dist u v : ℝ) ≤
                (2 * ((r : ℝ) - 1) * (3 * (r : ℝ) + 2) /
                (2 * (r : ℝ) ^ 2 - 1)) * ((n : ℝ) / (d : ℝ)) + C
