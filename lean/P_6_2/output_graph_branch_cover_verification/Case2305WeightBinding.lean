import P_6_2.output_graph_branch_cover_verification.CaseWeightBindings
import P_6_2.output_graph_branch_cover_verification.Case2305
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart036
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase2305
open TanukiP62.OutputGraphObstruction WeightBindings
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def representative : RawRepresentativeCode := CertificateData.representativeBlock0144[1]!
theorem weight_array_eq : Case2305.weights=representative.orderedWeights := by decide +kernel
theorem weight_binding (q : Fin 256) : Case2305.getWeight q.val=representative.orderedWeights[q.val]! :=
  weight_table_binding Case2305.weights representative weight_array_eq q
#print axioms weight_array_eq
#print axioms weight_binding
end TanukiP62.OutputGraphBranchCover.AcceptedCase2305
