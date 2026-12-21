import sl3_F_2.triangle_free_min6_equivalence18.Check00
import sl3_F_2.triangle_free_min6_equivalence18.Check01
import sl3_F_2.triangle_free_min6_equivalence18.Check02
import sl3_F_2.triangle_free_min6_equivalence18.Check03
import sl3_F_2.triangle_free_min6_equivalence18.Check04
import sl3_F_2.triangle_free_min6_equivalence18.Check05
import sl3_F_2.triangle_free_min6_equivalence18.Check06
import sl3_F_2.triangle_free_min6_equivalence18.Check07
import sl3_F_2.triangle_free_min6_equivalence18.Check08
import sl3_F_2.triangle_free_min6_equivalence18.Check09
import sl3_F_2.triangle_free_min6_equivalence18.Check10
import sl3_F_2.triangle_free_min6_equivalence18.Check11
import sl3_F_2.triangle_free_min6_equivalence18.Check12
import sl3_F_2.triangle_free_min6_equivalence18.Check13
import sl3_F_2.triangle_free_min6_equivalence18.Check14
import sl3_F_2.triangle_free_min6_equivalence18.Check15
import sl3_F_2.triangle_free_min6_equivalence18.Check16
namespace Sl3Rank.TriangleFreeEquivalence
set_option maxHeartbeats 10000000
theorem records_ready (r : Record) (hr : r∈records) : r.Ready := by
  have h : records.all (fun r => decide r.Ready)=true := by
    simp only [records,List.all_flatten,List.all_cons,List.all_nil,chunk0_checked,chunk1_checked,chunk2_checked,chunk3_checked,chunk4_checked,chunk5_checked,chunk6_checked,chunk7_checked,chunk8_checked,chunk9_checked,chunk10_checked,chunk11_checked,chunk12_checked,chunk13_checked,chunk14_checked,chunk15_checked,chunk16_checked,Bool.and_true]
  exact of_decide_eq_true (List.all_eq_true.1 h r hr)
end Sl3Rank.TriangleFreeEquivalence
#print axioms Sl3Rank.TriangleFreeEquivalence.records_ready
