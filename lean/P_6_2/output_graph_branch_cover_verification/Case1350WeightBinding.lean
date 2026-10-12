import P_6_2.output_graph_branch_cover_verification.CaseWeightBindings
import P_6_2.output_graph_branch_cover_verification.Case1350
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart021
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase1350
open TanukiP62.OutputGraphObstruction WeightBindings
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def representative : RawRepresentativeCode := CertificateData.representativeBlock0084[6]!
theorem weight_array_eq : Case1350.weights=representative.orderedWeights := by decide +kernel
theorem weight_binding (q : Fin 256) : Case1350.getWeight q.val=representative.orderedWeights[q.val]! :=
  weight_table_binding Case1350.weights representative weight_array_eq q
#print axioms weight_array_eq
#print axioms weight_binding
end TanukiP62.OutputGraphBranchCover.AcceptedCase1350
