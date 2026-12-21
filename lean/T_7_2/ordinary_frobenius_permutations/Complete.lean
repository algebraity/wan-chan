import T_7_2.ordinary_frobenius_permutations.Words

namespace TanukiT72.FrobeniusPermutations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem quotient_triple_top (i j l : Fin 7) :
    coordinates ((basis i * basis j) * basis l) 6 = symmetricTensor i j l := by
  rw [basis_mul i j]
  split_ifs with hij
  · rw [basis_mul_coordinates]
    rfl
  · have hsum : i.val + j.val + l.val ≠ 6 := by omega
    simp [symmetricTensor, hsum]

def permutedActualSlot {r : Nat} (p : Equiv.Perm (Fin 3))
    (u v w : Fin r → Vec) (slot : Fin 3) : Fin r → Vec :=
  sourceSlot u v (fun s => reversal (w s)) (p slot)

theorem arbitrary_permutation_coefficients {r : Nat} (p : Equiv.Perm (Fin 3))
    (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    coefficientExact (permutedActualSlot p u v w 0) (permutedActualSlot p u v w 1)
      (fun s => reversal (permutedActualSlot p u v w 2 s)) := by
  obtain ⟨n,hp⟩ := all_permutations_listed p
  unfold permutedActualSlot
  rw [hp 0, hp 1, hp 2]
  exact actual_coefficient_preservation n u v w h

theorem arbitrary_permutation_quotient {r : Nat} (p : Equiv.Perm (Fin 3))
    (u v w : Fin r → Vec)
    (h : ∀ a b : Vec, reconstructed u v w a b =
      coordinates (fromCoordinates a * fromCoordinates b)) :
    ∀ a b : Vec,
      reconstructed (permutedActualSlot p u v w 0) (permutedActualSlot p u v w 1)
        (fun s => reversal (permutedActualSlot p u v w 2 s)) a b =
      coordinates (fromCoordinates a * fromCoordinates b) :=
  (genuine_quotient_iff _ _ _).mpr
    (arbitrary_permutation_coefficients p u v w ((genuine_quotient_iff u v w).mp h))

theorem reversed_word_involution (word : Fin 128) : reverseWord (reverseWord word) = word := by
  apply Masks.mask_injective
  rw [reverse_mask, reverse_mask, reversal_involution]

#print axioms quotient_triple_top
#print axioms arbitrary_permutation_coefficients
#print axioms arbitrary_permutation_quotient
#print axioms reversed_word_involution
end
end TanukiT72.FrobeniusPermutations
