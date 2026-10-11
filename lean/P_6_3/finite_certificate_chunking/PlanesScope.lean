import P_6_3.finite_certificate_chunking.ChunkedSupportData
import P_6_3.finite_certificate_chunking.UniformBlocks
namespace TanukiP63.ChunkedSupportData
open UniformBlocks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem planeChunks_flat : SameColorSupportData.planeArray.toList = (planeChunks.toList.flatMap Array.toList).take 10706 := by
  rfl

theorem planeChunks_width : Width32 planeChunks := by
  have h : planeChunks.toList.all (fun row => decide (row.size = 32)) = true := by
    decide +kernel
  intro row hr
  exact of_decide_eq_true ((List.all_eq_true.mp h) row hr)

theorem planeChunks_enough : 10706 ≤ planeChunks.size * 32 := by
  decide +kernel

def cachedPlanes (i : Fin 10706) : SameColorSupportData.PlaneWitness :=
  cached planeChunks planeChunks_enough planeChunks_width i

theorem original_planeChunks_get_eq (i : Fin 10706) : SameColorSupportData.planes i = cachedPlanes i :=
  original_get_eq_cached SameColorSupportData.planeArray planeChunks (by rfl) planeChunks_enough planeChunks_width planeChunks_flat i

#print axioms planeChunks_flat
#print axioms planeChunks_width
#print axioms planeChunks_enough
#print axioms original_planeChunks_get_eq
end
end TanukiP63.ChunkedSupportData
