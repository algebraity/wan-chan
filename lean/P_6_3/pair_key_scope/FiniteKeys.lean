import P_6_3.pair_key_scope.Coverage
namespace TanukiP63.PairKeyScope
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_original_pair_keys_complete : PairKeysComplete := by
  unfold PairKeysComplete originalPairKeys expectedPairKeys
  rw [Array.toList_map]
  rfl

theorem all_original_same_color_pair_key_coverage : Support.SameColorPairKeyCoverage :=
  pair_coverage_of_exact_keys all_original_pair_keys_complete

#print axioms all_original_pair_keys_complete
#print axioms all_original_same_color_pair_key_coverage
end
end TanukiP63.PairKeyScope
