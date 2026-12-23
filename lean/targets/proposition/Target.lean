import Mathlib.Data.Nat.Log

def shannonDisplayedZero (v j : ℕ) : Prop :=
  j ≤ v.log2 ∧ v.testBit j = false

def shannonRowAllowed (a : ℕ → ℕ) (n v : ℕ) : Prop :=
  (∀ r : ℕ, r < n → a r ≠ v) ∧
  (∀ r i j : ℕ, r < n → shannonDisplayedZero (a r) i →
    shannonDisplayedZero v j →
    ¬ ((r + 1 = n ∧ (i + 2 = j ∨ j + 2 = i)) ∨
       (r + 2 = n ∧ (i + 1 = j ∨ j + 1 = i))))

def shannonLeastRows (a : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, shannonRowAllowed a n (a n) ∧
    ∀ v : ℕ, shannonRowAllowed a n v → a n ≤ v

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, shannonLeastRows a ∧ ∀ m : ℕ, ∃ n : ℕ, a n = m
