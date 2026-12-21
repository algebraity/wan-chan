import T_7_2.rank_16_lower_bound.Averaging
import Init.Data.Nat.Bitwise.Lemmas

namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def bitValue (b : Bool) : F2 := if b then 1 else 0
theorem bit_value_injective : Function.Injective bitValue := by decide
def coordinateMask {n : Nat} (word : Fin (2 ^ n)) : Coordinates n :=
  fun i => bitValue (word.val.testBit i.val)
def zeroWord (n : Nat) : Fin (2 ^ n) := ⟨0, Nat.two_pow_pos n⟩

theorem coordinate_mask_injective (n : Nat) :
    Function.Injective (@coordinateMask n) := by
  intro a b he
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < n
  · exact bit_value_injective (congrFun he ⟨i, hi⟩)
  · have hn : n ≤ i := by omega
    have hp : 2 ^ n ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) hn
    rw [Nat.testBit_lt_two_pow (lt_of_lt_of_le a.isLt hp),
      Nat.testBit_lt_two_pow (lt_of_lt_of_le b.isLt hp)]

theorem coordinate_mask_surjective (n : Nat) : Function.Surjective (@coordinateMask n) := by
  intro c
  by_contra hn
  have hr : c ∉ Set.range (@coordinateMask n) := hn
  have hlt := Fintype.card_lt_of_injective_of_notMem (@coordinateMask n)
    (coordinate_mask_injective n) hr
  rw [coordinate_card, Fintype.card_fin] at hlt
  omega

theorem coordinate_mask_zero (n : Nat) : coordinateMask (zeroWord n) = 0 := by
  ext i
  simp [coordinateMask, zeroWord, bitValue]

theorem coordinate_mask_nonzero {n : Nat} (word : Fin (2 ^ n)) :
    coordinateMask word ≠ 0 ↔ word.val ≠ 0 := by
  have he : coordinateMask word = 0 ↔ word = zeroWord n := by
    constructor
    · intro hz
      apply coordinate_mask_injective n
      exact hz.trans (coordinate_mask_zero n).symm
    · rintro rfl
      exact coordinate_mask_zero n
  have hw : word = zeroWord n ↔ word.val = 0 := by
    constructor
    · intro h
      exact congrArg Fin.val h
    · intro h
      exact Fin.ext h
  exact not_congr (he.trans hw)

#print axioms coordinate_mask_injective
#print axioms coordinate_mask_surjective
#print axioms coordinate_mask_nonzero
end
end TanukiT72.InternalRank16
