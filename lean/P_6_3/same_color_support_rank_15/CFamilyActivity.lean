import P_6_3.same_color_support_rank_15.CFamilyAlignment
import P_6_3.same_color_support_rank_15.SameColorSupportData
import P_6_3.sparse_product_minor_check.NatMatrixEquality
import P_6_3.activity_cap_transfer.ActivityTransfer
import P_6_3.compact_support_averaging_lower_bound.CanonicalKernel4Activity

open scoped BigOperators
namespace TanukiP63.Support.SameColorFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def CFamilyNatValid (s : Fin 492) : Prop := ∀ h : Fin 40,
  NatProductEqual (natMatrix 3 3 (SameColorAlignment.coefficients s h))
    (natMatrix 3 4 (CompactSupportData.kernels4 h))
    (natMatrix 3 4 ((SameColorSupportData.seeds s).embeddings h))

instance (s : Fin 492) : Decidable (CFamilyNatValid s) := by
  unfold CFamilyNatValid
  infer_instance

theorem c_family_actual_row_inclusion (s : Fin 492) (hc : CFamilyNatValid s) :
    ∀ h a j, (SameColorSupportData.seeds s).embeddings h a j =
      ∑ b : Fin 3, SameColorAlignment.coefficients s h a b *
        CompactSupportData.kernels4 h b j := by
  intro h a j
  have hm := matrix_product_equal_of_nat_check (SameColorAlignment.coefficients s h)
    (CompactSupportData.kernels4 h) ((SameColorSupportData.seeds s).embeddings h) (hc h)
  exact (congrFun (congrFun hm a) j).symm

theorem c_family_activity_cap (s : Fin 492) (hc : CFamilyNatValid s) :
    ActivityCap (SameColorSupportData.seeds s).embeddings 39 :=
  activity_cap_of_row_inclusion (SameColorSupportData.seeds s).embeddings
    CompactSupportData.kernels4 (SameColorAlignment.coefficients s)
    (c_family_actual_row_inclusion s hc) 39 CompactAssembly.canonical_kernel4_activity

#print axioms c_family_actual_row_inclusion
#print axioms c_family_activity_cap
end
end TanukiP63.Support.SameColorFinite
