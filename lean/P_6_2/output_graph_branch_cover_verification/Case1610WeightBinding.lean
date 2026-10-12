import P_6_2.output_graph_branch_cover_verification.CaseWeightBindings
import P_6_2.output_graph_branch_cover_verification.Case1610
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart025
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase1610
open TanukiP62.OutputGraphObstruction WeightBindings
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def representative : RawRepresentativeCode := CertificateData.representativeBlock0100[10]!
theorem weight_array_eq : Case1610.weights=representative.orderedWeights := by decide +kernel
theorem weight_binding (q : Fin 256) : Case1610.getWeight q.val=representative.orderedWeights[q.val]! :=
  weight_table_binding Case1610.weights representative weight_array_eq q
#print axioms weight_array_eq
#print axioms weight_binding
end TanukiP62.OutputGraphBranchCover.AcceptedCase1610
