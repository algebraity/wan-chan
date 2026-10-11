import P_6_3.compact_support_averaging_lower_bound.HyperplaneInterfaces
namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem hyperplane_block_10_valid : ∀ k : Fin 16,
    HyperplaneNatValid (hyperplaneIndex 10 k) := by
  decide +kernel
#print axioms hyperplane_block_10_valid
end
end TanukiP63.Support.CompactAssembly
