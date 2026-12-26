import Mathlib.Data.Nat.Hyperoperation

def interchangedTowerSum (x y : ℕ) : ℕ :=
  hyperoperation 4 x y + hyperoperation 4 y x

def isInterchangedSum (n : ℕ) : Prop :=
  ∃ x y : ℕ, 2 ≤ x ∧ 2 ≤ y ∧ interchangedTowerSum x y = n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, n ≤ 15251194969974 →
    (isInterchangedSum n ↔ n = 8 ∨ n = 43 ∨ n = 65792 ∨ n = 15251194969974)
