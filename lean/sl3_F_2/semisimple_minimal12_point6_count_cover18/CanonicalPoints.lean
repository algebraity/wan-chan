import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalPencils

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
open Sl3Rank.Sem12CountCover
set_option maxHeartbeats 10000000
set_option maxRecDepth 200000

theorem point_lower_00 :
    4≤(tau.contract1 (canonicalPoint 1)).rank := by
  rw [canonical_point_eq ⟨1,by decide⟩]
  change 4≤(tau.contract1 (vec 8 1)).rank
  exact rank_contract_ge_four (vec 8 1) (by decide +kernel)

theorem canonical_weight_00 (n : Fin 15 → ℕ) :
    countWeight n 1=n 0+n 2+n 4+n 6+n 8+n 10+n 12+n 14 := by
  have hs : typeSet 1={0,2,4,6,8,10,12,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_01 :
    4≤(tau.contract1 (canonicalPoint 2)).rank := by
  rw [canonical_point_eq ⟨2,by decide⟩]
  change 4≤(tau.contract1 (vec 8 4)).rank
  exact rank_contract_ge_four (vec 8 4) (by decide +kernel)

theorem canonical_weight_01 (n : Fin 15 → ℕ) :
    countWeight n 2=n 1+n 2+n 5+n 6+n 9+n 10+n 13+n 14 := by
  have hs : typeSet 2={1,2,5,6,9,10,13,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_02 :
    6≤(tau.contract1 (canonicalPoint 3)).rank := by
  rw [canonical_point_eq ⟨3,by decide⟩]
  change 6≤(tau.contract1 (vec 8 5)).rank
  exact rank_contract_ge_six 5 (by decide) (by decide) (by decide +kernel)

theorem canonical_weight_02 (n : Fin 15 → ℕ) :
    countWeight n 3=n 0+n 1+n 4+n 5+n 8+n 9+n 12+n 13 := by
  have hs : typeSet 3={0,1,4,5,8,9,12,13} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_03 :
    4≤(tau.contract1 (canonicalPoint 4)).rank := by
  rw [canonical_point_eq ⟨4,by decide⟩]
  change 4≤(tau.contract1 (vec 8 64)).rank
  exact rank_contract_ge_four (vec 8 64) (by decide +kernel)

theorem canonical_weight_03 (n : Fin 15 → ℕ) :
    countWeight n 4=n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14 := by
  have hs : typeSet 4={3,4,5,6,11,12,13,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_04 :
    6≤(tau.contract1 (canonicalPoint 5)).rank := by
  rw [canonical_point_eq ⟨5,by decide⟩]
  change 6≤(tau.contract1 (vec 8 65)).rank
  exact rank_contract_ge_six 65 (by decide) (by decide) (by decide +kernel)

theorem canonical_weight_04 (n : Fin 15 → ℕ) :
    countWeight n 5=n 0+n 2+n 3+n 5+n 8+n 10+n 11+n 13 := by
  have hs : typeSet 5={0,2,3,5,8,10,11,13} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_05 :
    6≤(tau.contract1 (canonicalPoint 6)).rank := by
  rw [canonical_point_eq ⟨6,by decide⟩]
  change 6≤(tau.contract1 (vec 8 68)).rank
  exact rank_contract_ge_six 68 (by decide) (by decide) (by decide +kernel)

theorem canonical_weight_05 (n : Fin 15 → ℕ) :
    countWeight n 6=n 1+n 2+n 3+n 4+n 9+n 10+n 11+n 12 := by
  have hs : typeSet 6={1,2,3,4,9,10,11,12} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_06 :
    4≤(tau.contract1 (canonicalPoint 7)).rank := by
  rw [canonical_point_eq ⟨7,by decide⟩]
  change 4≤(tau.contract1 (vec 8 69)).rank
  exact rank_contract_ge_four (vec 8 69) (by decide +kernel)

theorem canonical_weight_06 (n : Fin 15 → ℕ) :
    countWeight n 7=n 0+n 1+n 3+n 6+n 8+n 9+n 11+n 14 := by
  have hs : typeSet 7={0,1,3,6,8,9,11,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_07 :
    4≤(tau.contract1 (canonicalPoint 8)).rank := by
  rw [canonical_point_eq ⟨8,by decide⟩]
  change 4≤(tau.contract1 (vec 8 128)).rank
  exact rank_contract_ge_four (vec 8 128) (by decide +kernel)

theorem canonical_weight_07 (n : Fin 15 → ℕ) :
    countWeight n 8=n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14 := by
  have hs : typeSet 8={7,8,9,10,11,12,13,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_08 :
    4≤(tau.contract1 (canonicalPoint 9)).rank := by
  rw [canonical_point_eq ⟨9,by decide⟩]
  change 4≤(tau.contract1 (vec 8 129)).rank
  exact rank_contract_ge_four (vec 8 129) (by decide +kernel)

theorem canonical_weight_08 (n : Fin 15 → ℕ) :
    countWeight n 9=n 0+n 2+n 4+n 6+n 7+n 9+n 11+n 13 := by
  have hs : typeSet 9={0,2,4,6,7,9,11,13} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_09 :
    4≤(tau.contract1 (canonicalPoint 10)).rank := by
  rw [canonical_point_eq ⟨10,by decide⟩]
  change 4≤(tau.contract1 (vec 8 132)).rank
  exact rank_contract_ge_four (vec 8 132) (by decide +kernel)

theorem canonical_weight_09 (n : Fin 15 → ℕ) :
    countWeight n 10=n 1+n 2+n 5+n 6+n 7+n 8+n 11+n 12 := by
  have hs : typeSet 10={1,2,5,6,7,8,11,12} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_10 :
    6≤(tau.contract1 (canonicalPoint 11)).rank := by
  rw [canonical_point_eq ⟨11,by decide⟩]
  change 6≤(tau.contract1 (vec 8 133)).rank
  exact rank_contract_ge_six 133 (by decide) (by decide) (by decide +kernel)

theorem canonical_weight_10 (n : Fin 15 → ℕ) :
    countWeight n 11=n 0+n 1+n 4+n 5+n 7+n 10+n 11+n 14 := by
  have hs : typeSet 11={0,1,4,5,7,10,11,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_11 :
    4≤(tau.contract1 (canonicalPoint 12)).rank := by
  rw [canonical_point_eq ⟨12,by decide⟩]
  change 4≤(tau.contract1 (vec 8 192)).rank
  exact rank_contract_ge_four (vec 8 192) (by decide +kernel)

theorem canonical_weight_11 (n : Fin 15 → ℕ) :
    countWeight n 12=n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10 := by
  have hs : typeSet 12={3,4,5,6,7,8,9,10} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_12 :
    4≤(tau.contract1 (canonicalPoint 13)).rank := by
  rw [canonical_point_eq ⟨13,by decide⟩]
  change 4≤(tau.contract1 (vec 8 193)).rank
  exact rank_contract_ge_four (vec 8 193) (by decide +kernel)

theorem canonical_weight_12 (n : Fin 15 → ℕ) :
    countWeight n 13=n 0+n 2+n 3+n 5+n 7+n 9+n 12+n 14 := by
  have hs : typeSet 13={0,2,3,5,7,9,12,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_13 :
    4≤(tau.contract1 (canonicalPoint 14)).rank := by
  rw [canonical_point_eq ⟨14,by decide⟩]
  change 4≤(tau.contract1 (vec 8 196)).rank
  exact rank_contract_ge_four (vec 8 196) (by decide +kernel)

theorem canonical_weight_13 (n : Fin 15 → ℕ) :
    countWeight n 14=n 1+n 2+n 3+n 4+n 7+n 8+n 13+n 14 := by
  have hs : typeSet 14={1,2,3,4,7,8,13,14} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem point_lower_14 :
    6≤(tau.contract1 (canonicalPoint 15)).rank := by
  rw [canonical_point_eq ⟨15,by decide⟩]
  change 6≤(tau.contract1 (vec 8 197)).rank
  exact rank_contract_ge_six 197 (by decide) (by decide) (by decide +kernel)

theorem canonical_weight_14 (n : Fin 15 → ℕ) :
    countWeight n 15=n 0+n 1+n 3+n 6+n 7+n 10+n 12+n 13 := by
  have hs : typeSet 15={0,1,3,6,7,10,12,13} := by decide +kernel
  rw [countWeight,hs]
  simp only [Finset.sum_insert,Finset.sum_singleton,Finset.mem_insert,
    Finset.mem_singleton,Fin.reduceEq,or_self,not_false_eq_true,add_assoc]

theorem original_canonical_point_floor {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (z k : ℕ) (hk : k≤(tau.contract1 (canonicalPoint z)).rank) :
    k≤countWeight (multiplicity q) z := by
  have hh := D.rank_contract2_le_wt2 (canonicalPoint z)
  rw [hD,Tensor3.contract2,tau_isSymm.swap12_eq] at hh
  rw [original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout
    z (canonicalPoint z) rfl] at hh
  exact hk.trans hh

/-- Actual matrix point floors and all35 actual intrinsic pencils supply
all52 finite constraints for the same original twelve-factor histogram. -/
theorem original_canonical_necessary_counts {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : D.wt2 (canonicalPoint 4)=6) :
    NecessaryCounts (multiplicity q) := by
  obtain ⟨h0,h1,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51⟩ :=
    original_canonical_pencil_counts D hD e q hq hout hown
  have h2 := original_canonical_point_floor D hD e q hq hout 1 4 point_lower_00
  rw [canonical_weight_00] at h2
  have h3 := original_canonical_point_floor D hD e q hq hout 2 4 point_lower_01
  rw [canonical_weight_01] at h3
  have h4 := original_canonical_point_floor D hD e q hq hout 3 6 point_lower_02
  rw [canonical_weight_02] at h4
  have h5 := original_canonical_point_floor D hD e q hq hout 4 4 point_lower_03
  rw [canonical_weight_03] at h5
  have h6 := original_canonical_point_floor D hD e q hq hout 5 6 point_lower_04
  rw [canonical_weight_04] at h6
  have h7 := original_canonical_point_floor D hD e q hq hout 6 6 point_lower_05
  rw [canonical_weight_05] at h7
  have h8 := original_canonical_point_floor D hD e q hq hout 7 4 point_lower_06
  rw [canonical_weight_06] at h8
  have h9 := original_canonical_point_floor D hD e q hq hout 8 4 point_lower_07
  rw [canonical_weight_07] at h9
  have h10 := original_canonical_point_floor D hD e q hq hout 9 4 point_lower_08
  rw [canonical_weight_08] at h10
  have h11 := original_canonical_point_floor D hD e q hq hout 10 4 point_lower_09
  rw [canonical_weight_09] at h11
  have h12 := original_canonical_point_floor D hD e q hq hout 11 6 point_lower_10
  rw [canonical_weight_10] at h12
  have h13 := original_canonical_point_floor D hD e q hq hout 12 4 point_lower_11
  rw [canonical_weight_11] at h13
  have h14 := original_canonical_point_floor D hD e q hq hout 13 4 point_lower_12
  rw [canonical_weight_12] at h14
  have h15 := original_canonical_point_floor D hD e q hq hout 14 4 point_lower_13
  rw [canonical_weight_13] at h15
  have h16 := original_canonical_point_floor D hD e q hq hout 15 6 point_lower_14
  rw [canonical_weight_14] at h16
  exact ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,h16,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51⟩

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_point_floor
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_necessary_counts
