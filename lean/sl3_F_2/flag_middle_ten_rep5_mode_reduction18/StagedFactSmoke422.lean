import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.CacheStagedData
namespace Sl3Rank.BinaryMinor.Rep5.StagedTest
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem fact_good_422 : ∀ i : Fin 92,(separatorFacts ⟨54016+i.val,by omega⟩).good separatorRows bases := by decide +kernel
end Sl3Rank.BinaryMinor.Rep5.StagedTest
#print axioms Sl3Rank.BinaryMinor.Rep5.StagedTest.fact_good_422
