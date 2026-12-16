import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∀ k : ℕ, 1 ≤ k →
      (∀ i : ℕ, i < k → ¬ Nat.Prime (n + i + 1)) →
        ∃ p : Fin k → ℕ, Function.Injective p ∧
          ∀ i : Fin k, Nat.Prime (p i) ∧ p i ∣ n + (i : ℕ) + 1
