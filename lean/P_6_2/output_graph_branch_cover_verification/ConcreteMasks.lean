import P_6_2.output_graph_branch_cover_verification.CommonConcreteBridge
import P_6_2.output_graph_branch_cover_verification.FiberGetterAssembly
namespace TanukiP62.OutputGraphBranchCover.ConcreteMasks
open CommonMasks Chunked OutputGraphSymmetry BitMasks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def masks : MaskSystem := certifiedMaskSystem base_checked normalization_check
  getProjectedSpan getDependencyMask ConcreteNumeric.fiber_getter_all

theorem masks_actual : ActualMaskSystem masks :=
  certified_mask_system_actual getProjectedSpan getDependencyMask ConcreteNumeric.fiber_getter_all

theorem projected_span_zero : masks.spans 0=1 := by decide +kernel

theorem fixes_actual (v : Word) (g : Fin 6) :
    mem (fixedMasks[v.val]!) g.val ↔ wordAction g v=v :=
  checked_fixed_mem base_checked g v

#print axioms masks_actual
#print axioms projected_span_zero
#print axioms fixes_actual
end
end TanukiP62.OutputGraphBranchCover.ConcreteMasks
