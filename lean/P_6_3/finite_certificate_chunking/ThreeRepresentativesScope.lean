import P_6_3.finite_certificate_chunking.ChunkedSupportData
import P_6_3.finite_certificate_chunking.UniformBlocks
namespace TanukiP63.ChunkedSupportData
open UniformBlocks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem threeRepresentativeChunks_flat : ThreeCoverData.representativeArray.toList = (threeRepresentativeChunks.toList.flatMap Array.toList).take 1510 := by
  rfl

theorem threeRepresentativeChunks_width : Width32 threeRepresentativeChunks := by
  have h : threeRepresentativeChunks.toList.all (fun row => decide (row.size = 32)) = true := by
    decide +kernel
  intro row hr
  exact of_decide_eq_true ((List.all_eq_true.mp h) row hr)

theorem threeRepresentativeChunks_enough : 1510 ≤ threeRepresentativeChunks.size * 32 := by
  decide +kernel

def cachedThreeRepresentatives (i : Fin 1510) : Fin 13800 :=
  cached threeRepresentativeChunks threeRepresentativeChunks_enough threeRepresentativeChunks_width i

theorem original_threeRepresentativeChunks_get_eq (i : Fin 1510) : ThreeCoverData.representatives i = cachedThreeRepresentatives i :=
  original_get_eq_cached ThreeCoverData.representativeArray threeRepresentativeChunks (by rfl) threeRepresentativeChunks_enough threeRepresentativeChunks_width threeRepresentativeChunks_flat i

#print axioms threeRepresentativeChunks_flat
#print axioms threeRepresentativeChunks_width
#print axioms threeRepresentativeChunks_enough
#print axioms original_threeRepresentativeChunks_get_eq
end
end TanukiP63.ChunkedSupportData
