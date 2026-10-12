import P_6_2.encoding_semantics.Circuit
import P_6_2.encoding_semantics.ZeroPadding
import P_6_2.encoding_semantics.LinearForms

namespace TanukiP62.Binary
noncomputable section
set_option maxHeartbeats 0

/-- The exact unrestricted sixteen-slot binary circuit is satisfiable
precisely when an ordinary full coefficient formula of length≤16 exists. -/
theorem ordinary_bound_iff_circuit :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      coefficientExact u v w) ↔
    (∃ u v w pairs terms states, Circuit u v w pairs terms states) := by
  constructor
  · rintro ⟨r,hr,u,v,w,he⟩
    obtain ⟨u',v',w',he'⟩ := ZeroPadding.extend_sixteen u v w he hr
    obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension u' v' w' he'
    exact ⟨_,_,_,pairs,terms,states,hc⟩
  · rintro ⟨u,v,w,pairs,terms,states,hc⟩
    exact ⟨16,le_rfl,_,_,_,circuit_sound _ _ _ _ _ _ hc⟩

theorem ordinary_polynomial_bound_iff_circuit :
    (∃ r : Nat, r ≤ 16 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b) = inputPolynomial a * inputPolynomial b) ↔
    (∃ u v w pairs terms states, Circuit u v w pairs terms states) := by
  rw [←ordinary_bound_iff_circuit]
  simp only [genuine_polynomial_iff]

#print axioms ordinary_bound_iff_circuit
#print axioms ordinary_polynomial_bound_iff_circuit
end
end TanukiP62.Binary
