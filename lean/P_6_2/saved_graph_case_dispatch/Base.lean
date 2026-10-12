import P_6_2.prefix_refined_output_code_obstruction.RepresentativeGetterAssembly
import P_6_2.output_graph_branch_cover_verification.CaseExclusion
open TanukiP62.BooleanField TanukiP62.DistinctOutputProfile TanukiP62.OutputGraphSymmetry
open TanukiP62.OutputGraphObstruction TanukiP62.OutputGraphBranchCover
namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def SavedGraphsExcludedOn (lo hi : Nat) : Prop :=
  ∀ j : Nat, lo≤j → j<hi →
    ¬∃ F : Coeff →ₗ[F2] Packed,
      Necessary (fun q => (CertificateData.getRepresentative j).orderedWeights[q.val]!) F
theorem representative_graph_transport (j : Nat) (hj : j<2431)
    (hno : ¬∃ F : Coeff →ₗ[F2] Packed,
      Necessary (fun q => ((CertificateData.representativeBlock (j/16))[j%16]!).orderedWeights[q.val]!) F) :
    ¬∃ F : Coeff →ₗ[F2] Packed,
      Necessary (fun q => (CertificateData.getRepresentative j).orderedWeights[q.val]!) F := by
  rw [(CertificateData.representative_access_eq j hj).1]
  exact hno
#print axioms representative_graph_transport
end TanukiP62.SavedGraphCaseDispatch
