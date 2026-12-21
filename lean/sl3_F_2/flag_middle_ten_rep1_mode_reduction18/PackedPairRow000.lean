import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.CachePackedData
namespace Sl3Rank.BinaryMinor.Rep1.PackedTest
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem pair_row_link_000 : ∀ j : Fin 130,∀ h : (pairMask 0 j).val<256,∀ t : Fin 13,
 factLinks (pairFacts 0 j t) ⟨(pairMask 0 j).val,h⟩ (firstCodes 1 t) (retainedBasis 0 t) (retainedBasis j t) := by decide +kernel
end Sl3Rank.BinaryMinor.Rep1.PackedTest
#print axioms Sl3Rank.BinaryMinor.Rep1.PackedTest.pair_row_link_000
