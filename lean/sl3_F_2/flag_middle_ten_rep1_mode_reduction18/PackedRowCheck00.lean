import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.CachePackedData
namespace Sl3Rank.BinaryMinor.Rep1.PackedTest
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem row_good_00 : ∀ i : Fin 32,(separatorRows ⟨0+i.val,by omega⟩).good separatorPool := by decide +kernel
end Sl3Rank.BinaryMinor.Rep1.PackedTest
#print axioms Sl3Rank.BinaryMinor.Rep1.PackedTest.row_good_00
