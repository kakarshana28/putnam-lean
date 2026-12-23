
import Mathlib

theorem hermite_identity (x : ℝ) :
    ⌊x⌋ + ⌊x + 1 / 2⌋ = ⌊2 * x⌋ := by
  let n := ⌊x⌋
  have hlow : (n : ℝ) ≤ x := Int.floor_le x
  have hhigh : x < (n : ℝ) + 1 := Int.lt_floor_add_one x
  by_cases h : x - n < 1 / 2
  · have h1 : ⌊x + 1 / 2⌋ = n := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    have h2 : ⌊2 * x⌋ = 2 * n := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    rw [h1, h2]
    change n + n = 2 * n
    ring
  · have hfrac : (1 : ℝ) / 2 ≤ x - n := le_of_not_gt h
    have h1 : ⌊x + 1 / 2⌋ = n + 1 := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    have h2 : ⌊2 * x⌋ = 2 * n + 1 := by
      apply Int.floor_eq_iff.mpr
      constructor <;> push_cast <;> linarith
    rw [h1, h2]
    change n + (n + 1) = 2 * n + 1
    ring

#print axioms hermite_identity
