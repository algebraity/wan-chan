import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.CachePackedData
namespace Sl3Rank.BinaryMinor.Rep1.PackedTest
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem fact_good_000 : ∀ i : Fin 128,(separatorFacts ⟨0+i.val,by omega⟩).good separatorRows bases := by decide +kernel
end Sl3Rank.BinaryMinor.Rep1.PackedTest
#print axioms Sl3Rank.BinaryMinor.Rep1.PackedTest.fact_good_000
