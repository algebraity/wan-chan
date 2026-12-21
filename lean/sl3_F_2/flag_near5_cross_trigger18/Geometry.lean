import sl3_F_2.flag_near5_cross_trigger18.Common

namespace Sl3Rank.Sl3.FlagCross
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

/-- Actual binary FLAG geometry only: distinct commuting FLAGs sum to FLAG. -/
theorem commuting_sum_flag_checked : ∀ x∈flagsL,∀ y∈flagsL,x≠y →
    tau.contract1 (vec 8 x)*ᵥ vec 8 y=0 → (x ^^^ y)∈flagsL := by
  decide +kernel

theorem commuting_sum_flag (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hne : x≠y)
    (hw : vec 8 y∈radical tau (vec 8 x)) : (x ^^^ y)∈flagsL :=
  commuting_sum_flag_checked x hx y hy hne (mem_radical.1 hw)

end Sl3Rank.Sl3.FlagCross
#print axioms Sl3Rank.Sl3.FlagCross.commuting_sum_flag
