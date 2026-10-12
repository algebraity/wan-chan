import P_6_2.output_graph_branch_cover_verification.CaseWeightBindings
import P_6_2.output_graph_branch_cover_verification.Case0227
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart003
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0227
open TanukiP62.OutputGraphObstruction WeightBindings
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def representative : RawRepresentativeCode := CertificateData.representativeBlock0014[3]!
theorem weight_array_eq : Case0227.weights=representative.orderedWeights := by decide +kernel
theorem weight_binding (q : Fin 256) : Case0227.getWeight q.val=representative.orderedWeights[q.val]! :=
  weight_table_binding Case0227.weights representative weight_array_eq q
#print axioms weight_array_eq
#print axioms weight_binding
end TanukiP62.OutputGraphBranchCover.AcceptedCase0227
