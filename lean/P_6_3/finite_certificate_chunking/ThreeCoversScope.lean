import P_6_3.finite_certificate_chunking.ChunkedSupportData
import P_6_3.finite_certificate_chunking.UniformBlocks
namespace TanukiP63.ChunkedSupportData
open UniformBlocks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem threeCoverChunks_flat : ThreeCoverData.coverArray.toList = (threeCoverChunks.toList.flatMap Array.toList).take 13800 := by
  rfl

theorem threeCoverChunks_width : Width32 threeCoverChunks := by
  have h : threeCoverChunks.toList.all (fun row => decide (row.size = 32)) = true := by
    decide +kernel
  intro row hr
  exact of_decide_eq_true ((List.all_eq_true.mp h) row hr)

theorem threeCoverChunks_enough : 13800 ≤ threeCoverChunks.size * 32 := by
  decide +kernel

def cachedThreeCovers (i : Fin 13800) : ThreeCoverData.CoverWitness :=
  cached threeCoverChunks threeCoverChunks_enough threeCoverChunks_width i

theorem original_threeCoverChunks_get_eq (i : Fin 13800) : ThreeCoverData.cover i = cachedThreeCovers i :=
  original_get_eq_cached ThreeCoverData.coverArray threeCoverChunks (by rfl) threeCoverChunks_enough threeCoverChunks_width threeCoverChunks_flat i

#print axioms threeCoverChunks_flat
#print axioms threeCoverChunks_width
#print axioms threeCoverChunks_enough
#print axioms original_threeCoverChunks_get_eq
end
end TanukiP63.ChunkedSupportData
