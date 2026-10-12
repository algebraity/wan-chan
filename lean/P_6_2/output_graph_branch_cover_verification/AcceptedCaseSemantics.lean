import P_6_2.output_graph_branch_cover_verification.CaseSemantics
import P_6_2.output_graph_branch_cover_verification.DescriptorGetterAssembly
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open ConcreteMasks
noncomputable section

theorem accepted_case_branch_semantics (count : Nat) (row : Nat → RawCachedBranchRow)
    (weight : Nat → Nat) :
    BranchSemantics (makeCaseLookup count row weight) masks :=
  make_case_branch_semantics count row weight descriptor_getter_all

#print axioms accepted_case_branch_semantics
end
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
