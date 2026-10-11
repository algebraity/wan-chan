import P_6_3.encoding_semantics.Circuit
import P_6_3.encoding_semantics.ZeroPadding

namespace TanukiP63.Ternary
noncomputable section
set_option maxHeartbeats 0

/-- The exact shared rank14 Boolean circuit is satisfiable precisely when an
ordinary full-polynomial coefficient formula of length at most14 exists. -/
theorem ordinary_bound_iff_circuit :
    (∃ r : Nat, r≤14 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      coefficientExact u v w) ↔
    (∃ u v w pairs terms states, Circuit u v w pairs terms states) := by
  constructor
  · rintro ⟨r,hr,u,v,w,he⟩
    obtain ⟨u',v',w',he'⟩ := ZeroPadding.extend_fourteen u v w he hr
    obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension u' v' w' he'
    exact ⟨_,_,_,pairs,terms,states,hc⟩
  · rintro ⟨u,v,w,pairs,terms,states,hc⟩
    exact ⟨14,le_rfl,_,_,_,circuit_sound _ _ _ _ _ _ hc⟩

theorem ordinary_polynomial_bound_iff_circuit :
    (∃ r : Nat, r≤14 ∧ ∃ u v : Fin r → VecIn, ∃ w : Fin r → VecOut,
      ∀ a b, outputPolynomial (reconstructed u v w a b)=inputPolynomial a*inputPolynomial b) ↔
    (∃ u v w pairs terms states, Circuit u v w pairs terms states) := by
  rw [← ordinary_bound_iff_circuit]
  simp only [genuine_polynomial_iff]

#print axioms ordinary_bound_iff_circuit
#print axioms ordinary_polynomial_bound_iff_circuit
end
end TanukiP63.Ternary
