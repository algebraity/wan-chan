import P_6_2.output_graph_branch_cover_verification.CaseExclusion
import P_6_2.output_graph_branch_cover_verification.Case0000Accepted
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0000
open ConcreteNumeric BooleanField DistinctOutputProfile OutputGraphSymmetry
noncomputable section
theorem no_embedding : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (caseWeights caseLookup) F := by
  exact accepted_case_no_embedding Case0000.nodeCount Case0000.getRow Case0000.getWeight
    (fun i => rows_checked i.val i.isLt) ⟨Case0000.rootIndex,root_bound⟩
    root_depth root_span root_stabilizer
#print axioms no_embedding
end
end TanukiP62.OutputGraphBranchCover.AcceptedCase0000
