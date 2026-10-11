import P_6_3.compact_support_averaging_lower_bound.CompactSeedInterfaces

namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Every original referenced plane and actual nested embedding for seed3. -/
theorem compact_seed_3_nat_scope :
    ∀ h : Fin 40, ∀ m : Fin 13, CompactSeedNatScope ⟨3, by decide⟩ h m := by
  decide +kernel

#print axioms compact_seed_3_nat_scope
end
end TanukiP63.Support.CompactAssembly
