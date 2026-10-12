import P_6_2.output_graph_branch_cover_verification.TypedRows
import P_6_2.output_graph_branch_cover_verification.CommonTransitionMeanings
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
open OutputGraphSymmetry BitMasks FiberMasks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem certified_mask_system_actual (spans dependencies : Nat → Nat)
    (hd : ∀ i,dependencies i=fiberMask (spans i)) :
    ActualMaskSystem (certifiedMaskSystem base_checked normalization_check spans dependencies hd) := by
  constructor
  · intro v;rfl
  · intro g v;rfl

/-- The accepted finite descriptor and transition obligations are sufficient
for the typed-row endpoint, with no native verification flag as a premise. -/
theorem certified_branch_semantics (c : BranchLookup) (spans dependencies : Nat → Nat)
    (hd : ∀ i,dependencies i=fiberMask (spans i))
    (hcovers : ∀ i : Nat,i<c.descriptorCount →
      descriptorCover (certifiedMaskSystem base_checked normalization_check spans dependencies hd)
        (c.descriptor i)=true)
    (htransitions : ∀ t : Nat,t<c.transitionCount →
      (c.transition t).2.1<256 ∧
      spans (c.transition t).2.2=spans (c.transition t).1 |||
        translate (maskWord (c.transition t).2.1) (spans (c.transition t).1))
    (hfix : ∀ v : Word,c.fixedMask v.val=fixedMasks[v.val]!) :
    BranchSemantics c (certifiedMaskSystem base_checked normalization_check spans dependencies hd) := by
  constructor
  · exact certified_mask_system_actual spans dependencies hd
  · exact hcovers
  · intro t ht v hv
    obtain ⟨ha,he⟩:=htransitions t ht
    exact checked_projected_transition _ _ _ _ ha he v hv
  · intro v g
    rw [hfix v]
    exact checked_fixed_mem base_checked g v

#print axioms certified_mask_system_actual
#print axioms certified_branch_semantics
end
end TanukiP62.OutputGraphBranchCover.CommonMasks
