import P_6_2.output_graph_branch_cover_verification.CaseWeightBindings
import P_6_2.output_graph_branch_cover_verification.Case1829
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart028
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase1829
open TanukiP62.OutputGraphObstruction WeightBindings
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def representative : RawRepresentativeCode := CertificateData.representativeBlock0114[5]!
theorem weight_array_eq : Case1829.weights=representative.orderedWeights := by decide +kernel
theorem weight_binding (q : Fin 256) : Case1829.getWeight q.val=representative.orderedWeights[q.val]! :=
  weight_table_binding Case1829.weights representative weight_array_eq q
#print axioms weight_array_eq
#print axioms weight_binding
end TanukiP62.OutputGraphBranchCover.AcceptedCase1829
