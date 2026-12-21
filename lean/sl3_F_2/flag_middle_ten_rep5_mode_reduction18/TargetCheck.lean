import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.CacheData
namespace Sl3Rank.BinaryMinor.Rep5
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem all_targets : ∀ h : Fin 583,tensorFunctional (separatorPool h) (tau.map R Q Q)=1 := by decide +kernel
end Sl3Rank.BinaryMinor.Rep5
#print axioms Sl3Rank.BinaryMinor.Rep5.all_targets
