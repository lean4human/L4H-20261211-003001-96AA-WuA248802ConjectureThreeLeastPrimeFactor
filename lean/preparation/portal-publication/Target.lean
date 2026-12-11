import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, n % 5 ≠ 0 →
    Nat.minFac (2 ^ (2 ^ (84 * n + 22) + 2) + 3) = 523
