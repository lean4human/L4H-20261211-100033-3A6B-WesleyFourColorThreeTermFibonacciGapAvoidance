import Mathlib

def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 0 < N →
    ∃ c : Set.Icc (1 : ℕ) N → Fin 4,
      ∀ x y z : Set.Icc (1 : ℕ) N,
        x.val < y.val →
        y.val < z.val →
        (∃ i : ℕ, 1 ≤ i ∧ y.val - x.val = Nat.fib i) →
        (∃ j : ℕ, 1 ≤ j ∧ z.val - y.val = Nat.fib j) →
        ¬ (c x = c y ∧ c y = c z)
