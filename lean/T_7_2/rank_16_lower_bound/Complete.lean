import T_7_2.rank_16_lower_bound.AcceptedNodes
import T_7_2.encoding_semantics.ActualForms

namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem actual_support_bound (i : Fin 200) : Proven (actualNodes i) :=
  all_nodes_proven actualNodes actual_node_rules i

theorem ordinary_length_at_least_sixteen (r : Nat) (u v w : Fin r → Vec)
    (h : coefficientExact u v w) : 16 ≤ r := by
  have hs := actual_support_bound ⟨199, by decide⟩ r u v w h
  have hl := support_le_length (actualNodes ⟨199, by decide⟩).basis u
  exact hs.trans hl

theorem genuine_quotient_length_at_least_sixteen (r : Nat) (u v w : Fin r → Vec)
    (h : ∀ a b : Vec, reconstructed u v w a b =
      coordinates (fromCoordinates a * fromCoordinates b)) : 16 ≤ r :=
  ordinary_length_at_least_sixteen r u v w ((genuine_quotient_iff u v w).mp h)

theorem actual_ordinary_length_at_least_sixteen (r : Nat)
    (alpha beta : Fin r → (QuotientType →ₗ[F2] F2)) (c : Fin r → QuotientType)
    (h : LinearForms.ActualFormulaExact alpha beta c) : 16 ≤ r := by
  obtain ⟨u, v, _, _, he⟩ := LinearForms.actual_formula_coordinates alpha beta c
  exact ordinary_length_at_least_sixteen r u v _ (he.mp h)

theorem no_fifteen : ¬ ∃ (r : Nat), r ≤ 15 ∧ ∃ u v w : Fin r → Vec,
    coefficientExact u v w := by
  rintro ⟨r, hr, u, v, w, he⟩
  have hl := ordinary_length_at_least_sixteen r u v w he
  omega

#print axioms actual_support_bound
#print axioms ordinary_length_at_least_sixteen
#print axioms genuine_quotient_length_at_least_sixteen
#print axioms actual_ordinary_length_at_least_sixteen
#print axioms no_fifteen
end
end TanukiT72.InternalRank16
