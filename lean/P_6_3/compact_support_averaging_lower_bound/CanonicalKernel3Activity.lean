import P_6_3.sparse_product_minor_check.SparseMinorCheck

namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem canonical_kernel3_activity : ActivityCap CompactSupportData.kernels3 12 := by
  unfold ActivityCap activityCount Activity CompactSupportData.kernels3
    CompactSupportData.kernel3Codes CompactSupportData.fieldMatrix CompactSupportData.fieldDigit
  decide +kernel

#print axioms canonical_kernel3_activity
end
end TanukiP63.Support.CompactAssembly
