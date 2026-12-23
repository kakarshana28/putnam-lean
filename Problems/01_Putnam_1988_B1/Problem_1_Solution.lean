
import Mathlib

theorem putnam_1988_b1 (n : ℤ)
    (h : ∃ a b : ℤ, 2 ≤ a ∧ 2 ≤ b ∧ n = a * b) :
    ∃ x y z : ℤ, 0 < x ∧ 0 < y ∧ 0 < z ∧
      n = x * y + x * z + y * z + 1 := by
  obtain ⟨a, b, ha, hb, hab⟩ := h
  refine ⟨a - 1, b - 1, 1, ?_, ?_, by norm_num, ?_⟩
  · omega
  · omega
  · rw [hab]
    ring

#print axioms putnam_1988_b1
