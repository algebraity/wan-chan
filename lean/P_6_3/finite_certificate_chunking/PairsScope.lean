import P_6_3.finite_certificate_chunking.ChunkedSupportData
import P_6_3.finite_certificate_chunking.UniformBlocks
namespace TanukiP63.ChunkedSupportData
open UniformBlocks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem pairChunks_flat : SameColorSupportData.pairArray.toList = (pairChunks.toList.flatMap Array.toList).take 16218 := by
  rfl

theorem pairChunks_width : Width32 pairChunks := by
  have h : pairChunks.toList.all (fun row => decide (row.size = 32)) = true := by
    decide +kernel
  intro row hr
  exact of_decide_eq_true ((List.all_eq_true.mp h) row hr)

theorem pairChunks_enough : 16218 ≤ pairChunks.size * 32 := by
  decide +kernel

def cachedPairs (i : Fin 16218) : SameColorSupportData.PairWitness :=
  cached pairChunks pairChunks_enough pairChunks_width i

theorem original_pairChunks_get_eq (i : Fin 16218) : SameColorSupportData.pairs i = cachedPairs i :=
  original_get_eq_cached SameColorSupportData.pairArray pairChunks (by rfl) pairChunks_enough pairChunks_width pairChunks_flat i

#print axioms pairChunks_flat
#print axioms pairChunks_width
#print axioms pairChunks_enough
#print axioms original_pairChunks_get_eq
end
end TanukiP63.ChunkedSupportData
