import Mathlib

open scoped BigOperators

/-- The first `N` steps are unit rises or unit descents. -/
def chardineWalk (u : ℕ → ℤ) (N : ℕ) : Prop :=
  ∀ i < N, u (i + 1) = u i + 1 ∨ u (i + 1) = u i - 1

/-- The height and relative-area conditions for a witness at an earlier time `s`. -/
def chardineWitness (u : ℕ → ℤ) (s t : ℕ) : Prop :=
  u t = u s + 1 ∧ ∑ i ∈ Finset.Ico s t, (u i - u s) = -1

/-- Each rising step with at least one earlier witness counts once. -/
noncomputable def chardineWitnessedUps (u : ℕ → ℤ) (N : ℕ) : ℕ := by
  classical
  exact ((Finset.range N).filter fun t =>
    u (t + 1) = u t + 1 ∧ ∃ s < t, chardineWitness u s t).card

/-- The number of down-steps among the first `N` steps. -/
def chardineDowns (u : ℕ → ℤ) (N : ℕ) : ℕ :=
  ((Finset.range N).filter fun t => u (t + 1) = u t - 1).card

/-- Chardine's Problem 9.2, arXiv:2612.03291v1, §9, p. 11. -/
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, c < 2 ∧ ∀ (u : ℕ → ℤ) (N : ℕ),
    chardineWalk u N → (chardineWitnessedUps u N : ℝ) ≤ c * (chardineDowns u N : ℝ)
