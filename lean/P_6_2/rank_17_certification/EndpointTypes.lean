import P_6_2.rank_17_certification.Complete
open TanukiP62
namespace Rank17ReleaseTypes
noncomputable section
set_option maxHeartbeats 0

theorem type_no_sixteen : ¬∃ (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut), coefficientExact u v w :=
  @TanukiP62.RankSeventeenCertification.Complete.no_sixteen
#print axioms type_no_sixteen
#check type_no_sixteen

theorem type_ordinary_coefficient_rank_at_least_seventeen : ∀ {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut), coefficientExact u v w → 17 ≤ r :=
  @TanukiP62.RankSeventeenCertification.Complete.ordinary_coefficient_rank_at_least_seventeen
#print axioms type_ordinary_coefficient_rank_at_least_seventeen
#check type_ordinary_coefficient_rank_at_least_seventeen

theorem type_ordinary_full_polynomial_rank_at_least_seventeen : ∀ {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut), (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) = inputPolynomial x * inputPolynomial y) → 17 ≤ r :=
  @TanukiP62.RankSeventeenCertification.Complete.ordinary_full_polynomial_rank_at_least_seventeen
#print axioms type_ordinary_full_polynomial_rank_at_least_seventeen
#check type_ordinary_full_polynomial_rank_at_least_seventeen

theorem type_ordinary_rank_exact_seventeen : (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), coefficientExact u v w) ∧ (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut), coefficientExact u v w → 17 ≤ r) :=
  @TanukiP62.RankSeventeenCertification.Complete.ordinary_rank_exact_seventeen
#print axioms type_ordinary_rank_exact_seventeen
#check type_ordinary_rank_exact_seventeen

theorem type_full_polynomial_rank_exact_seventeen : (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), ∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) = inputPolynomial x * inputPolynomial y) ∧ (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut), (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) = inputPolynomial x * inputPolynomial y) → 17 ≤ r) :=
  @TanukiP62.RankSeventeenCertification.Complete.full_polynomial_rank_exact_seventeen
#print axioms type_full_polynomial_rank_exact_seventeen
#check type_full_polynomial_rank_exact_seventeen
end
end Rank17ReleaseTypes
