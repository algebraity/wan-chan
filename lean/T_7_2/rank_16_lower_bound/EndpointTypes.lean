import T_7_2.rank_16_lower_bound.Complete

namespace TanukiT72.InternalRank16.EndpointTypes

theorem coefficient_lower : ∀ (r : Nat) (u v w : Fin r → Vec),
    coefficientExact u v w → 16 ≤ r :=
  @InternalRank16.ordinary_length_at_least_sixteen

theorem genuine_quotient_lower : ∀ (r : Nat) (u v w : Fin r → Vec),
    (∀ a b : Vec, reconstructed u v w a b =
      coordinates (fromCoordinates a * fromCoordinates b)) → 16 ≤ r :=
  @InternalRank16.genuine_quotient_length_at_least_sixteen

theorem actual_functional_lower : ∀ (r : Nat)
    (alpha beta : Fin r → (QuotientType →ₗ[F2] F2)) (c : Fin r → QuotientType),
    LinearForms.ActualFormulaExact alpha beta c → 16 ≤ r :=
  @InternalRank16.actual_ordinary_length_at_least_sixteen

theorem excluded_fifteen : ¬ ∃ (r : Nat), r ≤ 15 ∧ ∃ u v w : Fin r → Vec,
    coefficientExact u v w := @InternalRank16.no_fifteen

#print axioms coefficient_lower
#print axioms genuine_quotient_lower
#print axioms actual_functional_lower
#print axioms excluded_fifteen
end TanukiT72.InternalRank16.EndpointTypes
