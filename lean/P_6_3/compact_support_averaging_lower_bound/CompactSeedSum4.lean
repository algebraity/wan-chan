import P_6_3.compact_support_averaging_lower_bound.CompactSeedInterfaces

namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The original strict plane/three integer thresholds for this exact seed. -/
theorem compact_seed_4_sum_valid : CompactSeedSumValid ⟨4,by decide⟩ := by
  decide +kernel

#print axioms compact_seed_4_sum_valid
end
end TanukiP63.Support.CompactAssembly
