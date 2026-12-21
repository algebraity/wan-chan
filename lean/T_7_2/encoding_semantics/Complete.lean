import T_7_2.encoding_semantics.Circuit
import T_7_2.encoding_semantics.ZeroPadding
import T_7_2.encoding_semantics.LinearForms

namespace TanukiT72.BooleanCircuit
noncomputable section

theorem ordinary_bound_iff_circuit :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec, coefficientExact u v w) ↔
      (∃ u v w pairs terms states, Circuit u v w pairs terms states) := by
  constructor
  · rintro ⟨r, hr, u, v, w, he⟩
    obtain ⟨u', v', w', he'⟩ := ZeroPadding.extend_seventeen u v w he hr
    obtain ⟨pairs, terms, states, hc⟩ := field_formula_extension u' v' w' he'
    exact ⟨_, _, _, pairs, terms, states, hc⟩
  · rintro ⟨u, v, w, pairs, terms, states, hc⟩
    exact ⟨17, le_rfl, _, _, _, circuit_sound _ _ _ _ _ _ hc⟩

theorem ordinary_quotient_bound_iff_circuit :
    (∃ r : Nat, r ≤ 17 ∧ ∃ u v w : Fin r → Vec,
      ∀ a b : Vec, reconstructed u v w a b =
        coordinates (fromCoordinates a * fromCoordinates b)) ↔
      (∃ u v w pairs terms states, Circuit u v w pairs terms states) := by
  rw [← ordinary_bound_iff_circuit]
  simp only [genuine_quotient_iff]

#print axioms ordinary_bound_iff_circuit
#print axioms ordinary_quotient_bound_iff_circuit
end
end TanukiT72.BooleanCircuit
