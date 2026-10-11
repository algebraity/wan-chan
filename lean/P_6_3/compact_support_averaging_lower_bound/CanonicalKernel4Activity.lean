import P_6_3.sparse_product_minor_check.SparseMinorCheck

namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem canonical_kernel4_activity : ActivityCap CompactSupportData.kernels4 39 := by
  unfold ActivityCap activityCount Activity CompactSupportData.kernels4
    CompactSupportData.kernel4Codes CompactSupportData.fieldMatrix CompactSupportData.fieldDigit
  decide +kernel

#print axioms canonical_kernel4_activity
end
end TanukiP63.Support.CompactAssembly
