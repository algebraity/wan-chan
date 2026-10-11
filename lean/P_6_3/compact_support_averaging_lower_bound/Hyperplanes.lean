import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock0
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock1
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock2
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock3
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock4
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock5
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock6
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock7
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock8
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock9
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock10
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock11
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock12
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock13
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock14
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock15
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock16
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock17
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock18
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock19
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock20
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock21
import P_6_3.compact_support_averaging_lower_bound.HyperplaneBlock22
namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_original_hyperplane_nat_valid : ∀ i : Fin 364, HyperplaneNatValid i := by
  intro i
  obtain ⟨b,k,h⟩ := hyperplane_block_complete i
  rw [← h]
  fin_cases b
  · exact hyperplane_block_0_valid k
  · exact hyperplane_block_1_valid k
  · exact hyperplane_block_2_valid k
  · exact hyperplane_block_3_valid k
  · exact hyperplane_block_4_valid k
  · exact hyperplane_block_5_valid k
  · exact hyperplane_block_6_valid k
  · exact hyperplane_block_7_valid k
  · exact hyperplane_block_8_valid k
  · exact hyperplane_block_9_valid k
  · exact hyperplane_block_10_valid k
  · exact hyperplane_block_11_valid k
  · exact hyperplane_block_12_valid k
  · exact hyperplane_block_13_valid k
  · exact hyperplane_block_14_valid k
  · exact hyperplane_block_15_valid k
  · exact hyperplane_block_16_valid k
  · exact hyperplane_block_17_valid k
  · exact hyperplane_block_18_valid k
  · exact hyperplane_block_19_valid k
  · exact hyperplane_block_20_valid k
  · exact hyperplane_block_21_valid k
  · exact hyperplane_block_22_valid k

theorem all_original_kernel_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 364, (CompactSupportData.cover i).lower ≤ count u (CompactSupportData.kernels6 i) :=
  fun i => hyperplane_support_of_nat_check i (all_original_hyperplane_nat_valid i) u v w he

theorem all_original_required_kernel_support
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    ∀ i : Fin 364, CompactHyperplaneCoverData.requiredLower i ≤ count u (CompactSupportData.kernels6 i) :=
  fun i => (all_original_hyperplane_nat_valid i).2.2.1.trans (all_original_kernel_support u v w he i)

theorem all_original_kernel_annihilate : ∀ i : Fin 364, ∀ a : Fin 5,
    linearEval (CompactSupportData.projective6 i) (CompactSupportData.kernels6 i a) = 0 :=
  fun i => hyperplane_annihilation_of_nat_check i (all_original_hyperplane_nat_valid i)

#print axioms all_original_hyperplane_nat_valid
#print axioms all_original_kernel_support
#print axioms all_original_required_kernel_support
#print axioms all_original_kernel_annihilate
end
end TanukiP63.Support.CompactAssembly
