import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Order.Bounds.Basic

def hexPlace : ℕ → ℤ × ℤ
  | 0 => (0, 0)
  | i + 1 =>
    let (x, y) := hexPlace i
    if x > 0 ∧ y < 0 ∧ x + y > 0 then (x, y + 1)
    else if x > 0 ∧ y ≥ 0 then (x - 1, y + 1)
    else if x ≤ 0 ∧ x + y > 0 then (x - 1, y)
    else if x < 0 ∧ y > 0 then (x, y - 1)
    else if x < 0 then (x + 1, y - 1)
    else (x + 1, y)

def hexTouch (i j : ℕ) : Prop :=
  let dx := (hexPlace i).1 - (hexPlace j).1
  let dy := (hexPlace i).2 - (hexPlace j).2
  (dx, dy) ∈ [(0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1), (1, 0)]

def hexRules (a : ℕ → ℕ) : Prop :=
  a 0 = 2 ∧ ∀ i : ℕ, 0 < i →
    IsLeast {v : ℕ | 0 < v ∧ (∀ j < i, a j ≠ v) ∧
      ∀ j < i, hexTouch i j → 1 < Nat.gcd v (a j)} (a i)

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, hexRules a ∧ ∀ v : ℕ, 1 < v → ∃ i : ℕ, a i = v
