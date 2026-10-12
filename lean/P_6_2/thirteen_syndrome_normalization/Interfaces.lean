import P_6_2.prefix_refined_output_code_bridge.Code

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section

/-- The unchanged lower table controls every actual original-coordinate
codeword label; the minimum-two consequence is insufficient here. -/
theorem natural_labelled_lower (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (a : Fin 255) :
    savedLower a≤naturalWeight ((OutputProfileCode.matrix x).mulVecLin (decodeWord (positiveWord a))) := by
  rw [natural_profile_weight,← OutputProfileCode.compression_weight]
  exact OutputProfileCode.weighted_lower x st hp a

#print axioms natural_labelled_lower
end
end TanukiP62.ThirteenSyndrome
