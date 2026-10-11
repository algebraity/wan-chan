import P_6_3.finite_certificate_chunking.ChunkedSupportData
import P_6_3.finite_certificate_chunking.UniformBlocks
namespace TanukiP63.ChunkedSupportData
open UniformBlocks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem sameColorCoverChunks_flat : PlaneCoverData.sameColorCoverArray.toList = (sameColorCoverChunks.toList.flatMap Array.toList).take 10706 := by
  rfl

theorem sameColorCoverChunks_width : Width32 sameColorCoverChunks := by
  have h : sameColorCoverChunks.toList.all (fun row => decide (row.size = 32)) = true := by
    decide +kernel
  intro row hr
  exact of_decide_eq_true ((List.all_eq_true.mp h) row hr)

theorem sameColorCoverChunks_enough : 10706 ≤ sameColorCoverChunks.size * 32 := by
  decide +kernel

def cachedPlaneCovers (i : Fin 10706) : PlaneCoverData.CoverWitness :=
  cached sameColorCoverChunks sameColorCoverChunks_enough sameColorCoverChunks_width i

theorem original_sameColorCoverChunks_get_eq (i : Fin 10706) : PlaneCoverData.sameColorCover i = cachedPlaneCovers i :=
  original_get_eq_cached PlaneCoverData.sameColorCoverArray sameColorCoverChunks (by rfl) sameColorCoverChunks_enough sameColorCoverChunks_width sameColorCoverChunks_flat i

#print axioms sameColorCoverChunks_flat
#print axioms sameColorCoverChunks_width
#print axioms sameColorCoverChunks_enough
#print axioms original_sameColorCoverChunks_get_eq
end
end TanukiP63.ChunkedSupportData
