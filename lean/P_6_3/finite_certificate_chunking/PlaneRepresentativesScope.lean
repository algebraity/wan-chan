import P_6_3.finite_certificate_chunking.ChunkedSupportData
import P_6_3.finite_certificate_chunking.UniformBlocks
namespace TanukiP63.ChunkedSupportData
open UniformBlocks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem planeRepresentativeChunks_flat : PlaneCoverData.representativeArray.toList = (planeRepresentativeChunks.toList.flatMap Array.toList).take 526 := by
  rfl

theorem planeRepresentativeChunks_width : Width32 planeRepresentativeChunks := by
  have h : planeRepresentativeChunks.toList.all (fun row => decide (row.size = 32)) = true := by
    decide +kernel
  intro row hr
  exact of_decide_eq_true ((List.all_eq_true.mp h) row hr)

theorem planeRepresentativeChunks_enough : 526 ≤ planeRepresentativeChunks.size * 32 := by
  decide +kernel

def cachedPlaneRepresentatives (i : Fin 526) : CompactSupportData.PlaneWitness :=
  cached planeRepresentativeChunks planeRepresentativeChunks_enough planeRepresentativeChunks_width i

theorem original_planeRepresentativeChunks_get_eq (i : Fin 526) : PlaneCoverData.representatives i = cachedPlaneRepresentatives i :=
  original_get_eq_cached PlaneCoverData.representativeArray planeRepresentativeChunks (by rfl) planeRepresentativeChunks_enough planeRepresentativeChunks_width planeRepresentativeChunks_flat i

#print axioms planeRepresentativeChunks_flat
#print axioms planeRepresentativeChunks_width
#print axioms planeRepresentativeChunks_enough
#print axioms original_planeRepresentativeChunks_get_eq
end
end TanukiP63.ChunkedSupportData
