import P_6_2.rank_17_certification.Conditional
import P_6_2.final_code_cover_composition.ConcreteFiniteFields
import P_6_2.output_graph_raw_syndrome_cover_verification.RawExpectedFrameGetterV2
import P_6_2.saved_graph_case_dispatch.Actual

namespace TanukiP62.RankSeventeenCertification.Complete
noncomputable section
set_option maxHeartbeats 0

/-- The actual certificate uses only unconditional checked theorem dependencies. -/
def actual_certificate : FinalCodeCover.Certificate :=
  FinalCodeCover.certificate_of_raw_and_saved_graphs
    RawSyndromeCover.CertificateData.expectedFrameRawGet
    (fun f hf => RawSyndromeCover.CertificateData.expected_frame_raw_accepted f hf)
    SavedGraphCaseDispatch.saved_graphs_excluded

theorem no_sixteen :
    ¬∃ (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut), coefficientExact u v w :=
  RankSeventeenCertification.no_sixteen actual_certificate

theorem ordinary_coefficient_rank_at_least_seventeen {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut) (he : coefficientExact u v w) : 17≤r :=
  RankSeventeenCertification.ordinary_coefficient_lower actual_certificate u v w he

theorem ordinary_full_polynomial_rank_at_least_seventeen {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : ∀ x y : VecIn, outputPolynomial (reconstructed u v w x y)=
      inputPolynomial x * inputPolynomial y) : 17≤r :=
  RankSeventeenCertification.ordinary_full_polynomial_lower actual_certificate u v w he

theorem ordinary_rank_exact_seventeen :
    (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), coefficientExact u v w) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      coefficientExact u v w → 17≤r) :=
  RankSeventeenCertification.exact_ordinary_seventeen actual_certificate

theorem full_polynomial_rank_exact_seventeen :
    (∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut),
      ∀ x y : VecIn, outputPolynomial (reconstructed u v w x y)=
        inputPolynomial x * inputPolynomial y) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y)=
        inputPolynomial x * inputPolynomial y) → 17≤r) :=
  RankSeventeenCertification.exact_full_polynomial_seventeen actual_certificate

#print axioms actual_certificate
#print axioms no_sixteen
#print axioms ordinary_coefficient_rank_at_least_seventeen
#print axioms ordinary_full_polynomial_rank_at_least_seventeen
#print axioms ordinary_rank_exact_seventeen
#print axioms full_polynomial_rank_exact_seventeen
end
end TanukiP62.RankSeventeenCertification.Complete
