import P_6_2.output_graph_branch_cover_verification.CaseLookup
import P_6_2.output_graph_branch_cover_verification.ConcreteNumeric
import P_6_2.output_graph_branch_cover_verification.ConcreteMasks
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastAssembly
import P_6_2.output_graph_branch_cover_verification.Agent4TransitionGetterAssemblyFinal
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open CommonMasks Chunked ConcreteMasks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem descriptor_formal_numeric (d : RawBranchDescriptor) :
    descriptorCover masks d=descriptorCoverNat d := rfl

theorem make_case_branch_semantics (count : Nat) (row : Nat → RawCachedBranchRow)
    (weight : Nat → Nat)
    (hd : ∀ i : Nat,descriptorCoverNat (getDescriptor i)=true) :
    BranchSemantics (makeCaseLookup count row weight) masks := by
  apply certified_branch_semantics (makeCaseLookup count row weight)
    getProjectedSpan getDependencyMask fiber_getter_all
  · intro i _
    change descriptorCover masks (getDescriptor i)=true
    rw [descriptor_formal_numeric]
    exact hd i
  · intro t ht
    change t<19956 at ht
    obtain ⟨_,ha,_,he⟩ := Agent4TransitionCertificates.transition_getter_meaning t ht
    exact ⟨ha,he⟩
  · intro v
    exact fixed_mask_fast_eq v

#print axioms descriptor_formal_numeric
#print axioms make_case_branch_semantics
end
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
