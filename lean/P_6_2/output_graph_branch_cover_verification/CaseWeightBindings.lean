import P_6_2.prefix_refined_output_code_obstruction.RepresentativeDataTypes
namespace TanukiP62.OutputGraphBranchCover.WeightBindings
open TanukiP62.OutputGraphObstruction

theorem weight_table_binding (weights : Array Nat) (r : RawRepresentativeCode)
    (h : weights=r.orderedWeights)
    (q : Fin 256) :
    weights.getD q.val 0=r.orderedWeights[q.val]! := by
  rw [h]
  rfl

#print axioms weight_table_binding
end TanukiP62.OutputGraphBranchCover.WeightBindings
