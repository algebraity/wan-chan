import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope0
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope1
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope2
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope3
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope4
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope5
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope6
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope7
import P_6_3.compact_support_averaging_lower_bound.CompactSeedScope8

import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum0
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum1
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum2
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum3
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum4
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum5
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum6
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum7
import P_6_3.compact_support_averaging_lower_bound.CompactSeedSum8

namespace TanukiP63.Support.CompactAssembly
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_compact_seed_nat_scope :
    ∀ s : Fin 9, ∀ h : Fin 40, ∀ m : Fin 13, CompactSeedNatScope s h m :=
  (Fin.cases compact_seed_0_nat_scope (Fin.cases compact_seed_1_nat_scope (Fin.cases compact_seed_2_nat_scope (Fin.cases compact_seed_3_nat_scope (Fin.cases compact_seed_4_nat_scope (Fin.cases compact_seed_5_nat_scope (Fin.cases compact_seed_6_nat_scope (Fin.cases compact_seed_7_nat_scope (Fin.cases compact_seed_8_nat_scope (fun i : Fin 0 => Fin.elim0 i))))))))))


theorem all_compact_seed_scope :
    ∀ s : Fin 9, ∀ h : Fin 40, ∀ m : Fin 13, CompactSeedScope s h m :=
  fun s h m => compact_seed_scope_of_nat_check s h m (all_compact_seed_nat_scope s h m)

theorem all_compact_seed_sums_valid : ∀ s : Fin 9, CompactSeedSumValid s :=
  (Fin.cases compact_seed_0_sum_valid (Fin.cases compact_seed_1_sum_valid (Fin.cases compact_seed_2_sum_valid (Fin.cases compact_seed_3_sum_valid (Fin.cases compact_seed_4_sum_valid (Fin.cases compact_seed_5_sum_valid (Fin.cases compact_seed_6_sum_valid (Fin.cases compact_seed_7_sum_valid (Fin.cases compact_seed_8_sum_valid (fun i : Fin 0 => Fin.elim0 i))))))))))

#print axioms all_compact_seed_scope
#print axioms all_compact_seed_sums_valid

#print axioms all_compact_seed_nat_scope
end
end TanukiP63.Support.CompactAssembly
