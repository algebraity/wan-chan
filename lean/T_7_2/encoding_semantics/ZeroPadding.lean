import T_7_2.encoding_semantics.Quotient
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiT72.ZeroPadding
noncomputable section
set_option maxHeartbeats 0

theorem append_zero_exact {r : Nat}
    (u v : Fin r → Vec) (w : Fin r → Vec)
    (h : coefficientExact u v w) :
    coefficientExact (Fin.lastCases (0 : Vec) u)
      (Fin.lastCases (0 : Vec) v) (Fin.lastCases (0 : Vec) w) := by
  intro i j k
  rw [Fin.sum_univ_castSucc]
  simpa using h i j k

theorem extend_exact {r q : Nat} (u v : Fin r → Vec) (w : Fin r → Vec)
    (h : coefficientExact u v w) (hle : r≤q) :
    ∃ u' v' : Fin q → Vec, ∃ w' : Fin q → Vec, coefficientExact u' v' w' := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hle
  refine ⟨Fin.append u (fun _ : Fin d => (0 : Vec)),
    Fin.append v (fun _ : Fin d => (0 : Vec)),
    Fin.append w (fun _ : Fin d => (0 : Vec)),?_⟩
  intro i j k
  rw [Fin.sum_univ_add]
  simpa using h i j k

theorem extend_seventeen {r : Nat} (u v : Fin r → Vec) (w : Fin r → Vec)
    (h : coefficientExact u v w) (hle : r≤17) :
    ∃ u' v' : Fin 17 → Vec, ∃ w' : Fin 17 → Vec, coefficientExact u' v' w' :=
  extend_exact u v w h hle

#print axioms append_zero_exact
#print axioms extend_exact
#print axioms extend_seventeen
end
end TanukiT72.ZeroPadding
