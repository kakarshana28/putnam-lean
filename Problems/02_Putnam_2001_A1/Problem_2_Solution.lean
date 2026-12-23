
import Mathlib

theorem putnam_2001_a1 {S : Type*} (op : S → S → S)
    (h : ∀ a b : S, op (op a b) a = b) (a b : S) :
    op a (op b a) = b := by
 -- Using the given identity with b * a and b.
  calc
    op a (op b a) = op (op (op b a) b) (op b a) := by
      rw [h b a]
    _ = b := h (op b a) b

#print axioms putnam_2001_a1
