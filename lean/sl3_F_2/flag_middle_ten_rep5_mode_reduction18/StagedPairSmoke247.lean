import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.StagedOccurrenceCodes
namespace Sl3Rank.BinaryMinor.Rep5.StagedTest
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem pair_code_smoke_247 : ∀ j : Fin 248,∀ t : Fin 13,pairLinkCode 247 j t=true := by decide +kernel
end Sl3Rank.BinaryMinor.Rep5.StagedTest
#print axioms Sl3Rank.BinaryMinor.Rep5.StagedTest.pair_code_smoke_247
