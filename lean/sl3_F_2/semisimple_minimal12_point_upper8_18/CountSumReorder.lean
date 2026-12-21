import Mathlib.Tactic
namespace Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 300000
theorem count_total_reordered (n : Fin 15 → ℕ)
    (h : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14+(n 0+n 1+n 2+n 7+n 8+n 9+n 10)=12) :
    n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14=12 := by
  calc
    _=n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14+(n 0+n 1+n 2+n 7+n 8+n 9+n 10) := by ac_rfl
    _=12 := h
end Sl3Rank.Sem12Upper8Arithmetic
#print axioms Sl3Rank.Sem12Upper8Arithmetic.count_total_reordered
