import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.CacheBalancedData
namespace Sl3Rank.BinaryMinor.Rep26.BalancedTest
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem fact_local_good_98 : ∀ i : Fin 101,
 (separatorFacts ⟨12544+i.val,by omega⟩).good separatorRows bases := by decide +kernel
end Sl3Rank.BinaryMinor.Rep26.BalancedTest
#print axioms Sl3Rank.BinaryMinor.Rep26.BalancedTest.fact_local_good_98
