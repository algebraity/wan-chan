import sl3_F_2.flag_near5_tight_four_obstruction18.PairedGeometry

namespace Sl3Rank.Sl3.FlagStrict
open Matrix Finset Bits PC FlagFour FlagFour.Finite.Leaves
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

/-- Required quotient weight from the two strict physical point floors. -/
def need (ell q : ℕ) : ℕ :=
  max (rankFloor q false+1-contribution ell q false)
      (rankFloor q true+1-contribution ell q true)

def parityBit (p q : ℕ) : ℕ := (vec 3 p ⬝ᵥ vec 3 q).val

def rounded (n b : ℕ) : ℕ := n+(if n%2=b then 0 else 1)

theorem rounded_le (n b j : ℕ) (hb : b<2) (hn : n≤j) (hp : j%2=b) : rounded n b≤j := by
  unfold rounded
  split_ifs with h
  · omega
  · omega

/-- Eight common lines and eight linear parity functions: every resulting
strict lower-weight sum is at least42. This is kernel reduction over64 cases. -/
theorem rounded_sum_checked : ∀ ell p : Fin 8,
    42≤∑ q : Fin 7,rounded (need ell.val (q.val+1)) (parityBit p.val (q.val+1)) := by
  decide +kernel

/-- The scalar part of own-live16: quotient weights with the strict actual
paired floors and linear parity have sum at least42. -/
theorem quotient_sum_ge_fortytwo (ell p : Fin 8) (j : Fin 7 → ℕ)
    (hp : ∀ q : Fin 7,j q%2=parityBit p.val (q.val+1))
    (hf : ∀ q : Fin 7,∀ bit : Bool,
      rankFloor (q.val+1) bit+1≤j q+contribution ell.val (q.val+1) bit) :
    42≤∑ q : Fin 7,j q := by
  have heach (q : Fin 7) : rounded (need ell.val (q.val+1)) (parityBit p.val (q.val+1))≤j q := by
    have hneed : need ell.val (q.val+1)≤j q := by
      exact max_le (Nat.sub_le_iff_le_add.2 (hf q false)) (Nat.sub_le_iff_le_add.2 (hf q true))
    exact rounded_le _ _ _ (ZMod.val_lt _) hneed (hp q)
  exact (rounded_sum_checked ell p).trans (sum_le_sum fun q _ => heach q)

end Sl3Rank.Sl3.FlagStrict
#print axioms Sl3Rank.Sl3.FlagStrict.quotient_sum_ge_fortytwo
