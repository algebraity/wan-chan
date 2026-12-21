import T_7_2.rank_16_lower_bound.Words

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def positiveWord (n : Nat) (m : Fin (2 ^ n - 1)) : Fin (2 ^ n) :=
  ⟨m.val + 1, by have hp := Nat.two_pow_pos n; omega⟩
def positiveCovector (n : Nat) (m : Fin (2 ^ n - 1)) : NonzeroCoordinates n :=
  ⟨coordinateMask (positiveWord n m), (coordinate_mask_nonzero _).mpr (by simp [positiveWord])⟩

theorem positive_covector_bijective (n : Nat) : Function.Bijective (positiveCovector n) := by
  constructor
  · intro a b he
    have hh := congrArg Subtype.val he
    have hw := coordinate_mask_injective n hh
    have hv := congrArg Fin.val hw
    apply Fin.ext
    change a.val + 1 = b.val + 1 at hv
    omega
  · intro h
    obtain ⟨word, hw⟩ := coordinate_mask_surjective n h.val
    have hp : word.val ≠ 0 := (coordinate_mask_nonzero word).mp (hw ▸ h.property)
    let m : Fin (2 ^ n - 1) := ⟨word.val - 1, by have ht := word.isLt; omega⟩
    refine ⟨m, ?_⟩
    apply Subtype.ext
    have he : positiveWord n m = word := Fin.ext (by simp only [positiveWord, m]; omega)
    exact (congrArg coordinateMask he).trans hw

def covectorEquiv (n : Nat) : Fin (2 ^ n - 1) ≃ NonzeroCoordinates n :=
  Equiv.ofBijective (positiveCovector n) (positive_covector_bijective n)

theorem positive_covector_sum (n : Nat) (f : Fin (2 ^ n - 1) → Nat) :
    (∑ h : NonzeroCoordinates n, f ((covectorEquiv n).symm h)) = ∑ m, f m := by
  have he := Equiv.sum_comp (covectorEquiv n)
    (fun h : NonzeroCoordinates n => f ((covectorEquiv n).symm h))
  simpa only [Equiv.symm_apply_apply] using he.symm

#print axioms positive_covector_bijective
#print axioms positive_covector_sum
end
end TanukiT72.InternalRank16
