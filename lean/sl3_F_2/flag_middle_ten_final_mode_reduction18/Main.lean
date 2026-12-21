import sl3_F_2.flag_middle_ten_final_mode_reduction18.Domains
import sl3_F_2.flag_middle_ten_final_mode_reduction18.ActualSeparators
import sl3_F_2.flag_middle_ten_final_mode_reduction18.Cases
import sl3_F_2.flag_middle_ten_final_mode_reduction18.Products
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

/-- Complete ordinary actual representatives 0 and 10 are excluded with all
near choices, full line preimages, and original ordinary product leaves. -/
theorem actual_final_cases_impossible (c : Fin 2) (C : CompletionAt (caseIds c)) : False := by
 obtain ⟨m,a,b,hbase,hmode⟩ := actual_domain_memberships c C
 have hret (i : Fin 28) (hcase : (modeRecords i).caseIndex=c)
     (hnear : (modeRecords i).near=m) :
     let ch := if (modeRecords i).side then a else b
     modeChoice (ch 0) (ch 1) (ch 2)∈retainedChoices i := by
   dsimp only
   let ch := if (modeRecords i).side then a else b
   apply actual_mode_retained c C i hcase ch (hmode i hcase hnear)
   · intro t
     rw [hnear]
     exact hbase true t
   · intro t
     rw [hnear]
     exact hbase false t
   · exact all_mode_partitions i (ch 0) (ch 1) (ch 2)
   · exact all_mode_separators i (ch 0) (ch 1) (ch 2)
 rcases base_partition c m with hsep | hcap | hsingle | hpair
 · exact actual_separator c C _ _ _ (hbase true) (hbase false)
     (all_base_separators c m hsep)
 · exact actual_simple_impossible c C (baseSimpleSide c m) _
     (hbase (baseSimpleSide c m)) (baseWitness c m) hcap
 · obtain ⟨i,hcase,hnear,hnil⟩ := hsingle
   have hr := hret i hcase hnear
   rw [hnil] at hr
   simpa using hr
 · obtain ⟨g,hgc,hgn⟩ := hpair
   have hg := pair_geometry g
   have hcU := hg.1.trans hgc
   have hcV := hg.2.1.trans hgc
   have hnU := hg.2.2.1.trans hgn
   have hnV := hg.2.2.2.1.trans hgn
   have hsU := hg.2.2.2.2.1
   have hsV := hg.2.2.2.2.2
   have hrU : modeChoice (a 0) (a 1) (a 2)∈retainedChoices (pairGroups g).U := by
     simpa only [hsU,↓reduceIte] using hret (pairGroups g).U hcU hnU
   have hrV : modeChoice (b 0) (b 1) (b 2)∈retainedChoices (pairGroups g).V := by
     simpa only [hsV,Bool.false_eq_true,↓reduceIte] using hret (pairGroups g).V hcV hnV
   have hmU : ∀ t,C.E.b t∈spanL 7 (modeBasis (pairGroups g).U (a 0) (a 1) (a 2) t) := by
     simpa only [hsU,↓reduceIte] using hmode (pairGroups g).U hcU hnU
   have hmV : ∀ t,C.E.c t∈spanL 7 (modeBasis (pairGroups g).V (b 0) (b 1) (b 2) t) := by
     simpa only [hsV,Bool.false_eq_true,↓reduceIte] using hmode (pairGroups g).V hcV hnV
   obtain ⟨u,hu,heu⟩ := retained_lookup g true (a 0) (a 1) (a 2) hrU
   obtain ⟨v,hv,hev⟩ := retained_lookup g false (b 0) (b 1) (b 2) hrV
   have hBU : ∀ t,C.E.b t∈spanL 7 (pairBasis g true (pairChoicesU g u) t) := by
     intro t
     rw [pair_basis_of_choice g true (pairChoicesU g u) a heu]
     exact hmU t
   have hCV : ∀ t,C.E.c t∈spanL 7 (pairBasis g false (pairChoicesV g v) t) := by
     intro t
     rw [pair_basis_of_choice g false (pairChoicesV g v) b hev]
     exact hmV t
   rcases pair_partition g u v hu hv with hsep | hleaf
   · have hh := all_pair_separators g u v hu hv hsep
     rw [hgc] at hh
     exact actual_separator c C _ _ _ hBU hCV hh
   · obtain ⟨k,hkg,hku,hkv⟩ := hleaf
     have hc0 : c=0 := by
       have hh := leaf_case_zero k
       rw [hkg] at hh
       exact hgc.symm.trans hh
     apply actual_product_impossible c C (by rw [hc0];rfl) k
     · intro t
       rw [hkg,hku]
       exact hBU t
     · intro t
       rw [hkg,hkv]
       exact hCV t

theorem actual_rep0_impossible (C : CompletionAt 0) : False := actual_final_cases_impossible 0 C
theorem actual_rep10_impossible (C : CompletionAt 10) : False := actual_final_cases_impossible 1 C
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_final_cases_impossible
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_rep0_impossible
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_rep10_impossible
