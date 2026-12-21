import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.CacheData
namespace Sl3Rank.BinaryMinor.Rep26
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
 theorem all_targets : ∀ h : Fin 260,tensorFunctional (separatorPool h) (tau.map R Q Q)=1 := by decide +kernel
end Sl3Rank.BinaryMinor.Rep26
#print axioms Sl3Rank.BinaryMinor.Rep26.all_targets
