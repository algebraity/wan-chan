import P_6_2.prefix_refined_output_code_obstruction.RepresentativeGetterAssembly
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressGetterAssembly
import P_6_2.prefix_refined_output_code_obstruction.SavedGraphJoin

namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData RawSyndromeCover.CertificateData
open BooleanField DistinctOutputProfile OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

theorem representative_check_all (j : Nat) (hj : j < 2431) :
    representativeCheck (getRepresentative j) (getDomainInverse j)=true :=
  (representative_getter_all j hj).1

theorem representative_address_all (j : Nat) (hj : j < 2431) :
    representativeAddressCheck j (getRawFrame (getRepresentative j).familyIndex)
      targetLengths[(getRepresentative j).familyIndex]!
      (getNormalizedTarget (getRepresentative j).familyIndex) (getRepresentative j)=true :=
  (representative_getter_all j hj).2

/-- The only remaining hypothesis here is the actual saved-weight graph
exclusion supplied by the separately accepted exhaustive branch trees. -/
theorem no_true_graph_getter (j : Nat) (hj : j < 2431)
    (hno : ¬∃ F : Coeff →ₗ[F2] Packed,
      Necessary (fun q => (getRepresentative j).orderedWeights[q.val]!) F) :
    ¬∃ F : Coeff →ₗ[F2] Packed,Necessary
      (fun q => PrefixRefinedCode.naturalWeight (orderedGenerator (getRepresentative j) (decodeWord q))) F :=
  no_true_graph_of_saved_weights _ _ (representative_check_all j hj) hno

#print axioms representative_check_all
#print axioms representative_address_all
#print axioms no_true_graph_getter
end
end TanukiP62.OutputGraphObstruction.CertificateData
