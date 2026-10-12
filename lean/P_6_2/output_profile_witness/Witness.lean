import P_6_2.output_profile_code_bridge.Profile

namespace TanukiP62.OutputProfileWitness
open BooleanField DistinctOutputProfile OutputProfileCode
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rowWords : Array Nat := #[2,35,53,73,107,112,131,168,184,187,205,223,247]

def witnessRows : OutputProfile.Rows := fun s j => Nat.testBit (rowWords[s.val]!) j.val

def weight (a : Fin 255) : Nat :=
  (Finset.univ.filter fun s : Fin 13 =>
    (matrix witnessRows).mulVecLin (decodeWord (positiveWord a)) s=1).card

/-- The exact saved lower table is satisfied by actual field dot products
of the displayed thirteen row masks, for every nonzero actual label. -/
theorem satisfies_all_bounds : ∀ a : Fin 255, savedLower a ≤ weight a := by
  unfold savedLower savedLowerArray weight matrix rows witnessRows rowWords
    decodeWord positiveWord value
  decide +kernel

theorem distinct_nonzero_words :
    rowWords.size=13 ∧ rowWords.toList.Nodup ∧
    ∀ s : Fin 13, 0<rowWords[s.val]! ∧ rowWords[s.val]!<256 := by
  unfold rowWords
  decide +kernel

#print axioms satisfies_all_bounds
#print axioms distinct_nonzero_words
end
end TanukiP62.OutputProfileWitness
