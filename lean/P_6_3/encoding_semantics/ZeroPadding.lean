import P_6_3.encoding_semantics.Polynomial
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiP63.ZeroPadding
noncomputable section
set_option maxHeartbeats 0

theorem append_zero_exact {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (h : coefficientExact u v w) :
    coefficientExact (Fin.lastCases (0 : VecIn) u)
      (Fin.lastCases (0 : VecIn) v) (Fin.lastCases (0 : VecOut) w) := by
  intro i j k
  rw [Fin.sum_univ_castSucc]
  simpa using h i j k

theorem extend_exact {r q : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (h : coefficientExact u v w) (hle : r≤q) :
    ∃ u' v' : Fin q → VecIn, ∃ w' : Fin q → VecOut, coefficientExact u' v' w' := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hle
  refine ⟨Fin.append u (fun _ : Fin d => (0 : VecIn)),
    Fin.append v (fun _ : Fin d => (0 : VecIn)),
    Fin.append w (fun _ : Fin d => (0 : VecOut)),?_⟩
  intro i j k
  rw [Fin.sum_univ_add]
  simpa using h i j k

theorem extend_fourteen {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (h : coefficientExact u v w) (hle : r≤14) :
    ∃ u' v' : Fin 14 → VecIn, ∃ w' : Fin 14 → VecOut, coefficientExact u' v' w' :=
  extend_exact u v w h hle

#print axioms append_zero_exact
#print axioms extend_exact
#print axioms extend_fourteen
end
end TanukiP63.ZeroPadding
