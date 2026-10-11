import P_6_3.finite_certificate_chunking.ChunkedSupportData
import P_6_3.finite_certificate_chunking.UniformBlocks
namespace TanukiP63.ChunkedSupportData
open UniformBlocks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem threeChunks_flat : SameColorSupportData.threeArray.toList = (threeChunks.toList.flatMap Array.toList).take 13800 := by
  rfl

theorem threeChunks_width : Width32 threeChunks := by
  have h : threeChunks.toList.all (fun row => decide (row.size = 32)) = true := by
    decide +kernel
  intro row hr
  exact of_decide_eq_true ((List.all_eq_true.mp h) row hr)

theorem threeChunks_enough : 13800 ≤ threeChunks.size * 32 := by
  decide +kernel

def cachedThrees (i : Fin 13800) : SameColorSupportData.ThreeWitness :=
  cached threeChunks threeChunks_enough threeChunks_width i

theorem original_threeChunks_get_eq (i : Fin 13800) : SameColorSupportData.threes i = cachedThrees i :=
  original_get_eq_cached SameColorSupportData.threeArray threeChunks (by rfl) threeChunks_enough threeChunks_width threeChunks_flat i

#print axioms threeChunks_flat
#print axioms threeChunks_width
#print axioms threeChunks_enough
#print axioms original_threeChunks_get_eq
end
end TanukiP63.ChunkedSupportData
