import P_6_2.prefix_refined_output_code_obstruction.RepresentativeComplete

namespace TanukiP62.OutputCodeObstruction
open BooleanField DistinctOutputProfile OutputGraphObstruction OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

/-- A saved-weight graph exclusion becomes a true ordinary Hamming-weight
exclusion through the checked actual ordered generator, without extra case metadata. -/
theorem no_true_graph_of_saved_weights (r : RawRepresentativeCode) (inverse : RawDomainInverse)
    (h : representativeCheck r inverse=true)
    (hno : ¬∃ F : Coeff →ₗ[F2] Packed,Necessary (fun q => r.orderedWeights[q.val]!) F) :
    ¬∃ F : Coeff →ₗ[F2] Packed,Necessary
      (fun q => PrefixRefinedCode.naturalWeight (orderedGenerator r (decodeWord q))) F := by
  have he : (fun q : Fin 256 => PrefixRefinedCode.naturalWeight (orderedGenerator r (decodeWord q)))=
      (fun q : Fin 256 => r.orderedWeights[q.val]!) := by
    funext q
    exact ((representative_structural_sound r inverse h).2.2 q).symm
  rw [he]
  exact hno

#print axioms no_true_graph_of_saved_weights
end
end TanukiP62.OutputCodeObstruction
