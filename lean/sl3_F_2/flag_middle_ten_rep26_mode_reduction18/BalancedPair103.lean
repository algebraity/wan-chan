import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.CacheBalancedData
namespace Sl3Rank.BinaryMinor.Rep26.BalancedTest
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem pair_row_link_103 : ∀ j : Fin 104,∀ h : (pairMask 103 j).val<260,∀ t : Fin 13,
 factLinks (pairFacts 103 j t) ⟨(pairMask 103 j).val,h⟩ (firstCodes 26 t) (retainedBasis 103 t) (retainedBasis j t) := by decide +kernel
end Sl3Rank.BinaryMinor.Rep26.BalancedTest
#print axioms Sl3Rank.BinaryMinor.Rep26.BalancedTest.pair_row_link_103
