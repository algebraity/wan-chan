import sl3_F_2.flag_near5_six_double_quotient18.P5Basic

namespace Sl3Rank.AltThree.FiveSpaces
open Matrix Bits Finset Superspaces Module
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem encoded_pair_cover (H : Submodule F2 V6) (hH : Module.finrank F2 H=2) :
    ∃ x y : Fin 64,H≤spanL 6 [x.val,y.val] := by
  classical
  let b : Basis (Fin 2) F2 H := (Module.finBasis F2 H).reindex (finCongr hH)
  choose f hf hv using fun i : Fin 2 => Sl3.exists_vec 6 (b i : V6)
  have hf64 (i : Fin 2) : f i<64 := hf i
  refine ⟨⟨f 0,hf64 0⟩,⟨f 1,hf64 1⟩,?_⟩
  intro v hvm
  have he := congrArg H.subtype (b.sum_repr ⟨v,hvm⟩)
  simp only [map_sum,map_smul,Submodule.subtype_apply] at he
  rw [← he]
  apply Submodule.sum_mem
  intro i _
  apply Submodule.smul_mem
  rw [← hv i]
  apply vec_mem_spanL
  fin_cases i <;> simp

theorem xor_bound : ∀ x y : Fin 64,x.val^^^y.val<64 := by decide +kernel

theorem span_pair_eq (x y : ℕ) :
    spanL 6 [x,y]=Submodule.span F2 ({vec 6 x,vec 6 y} : Set V6) := by
  unfold spanL
  congr 1
  ext z
  simp

theorem nonzero_span_pair (x y : Fin 64) (v : V6) (hv : v∈spanL 6 [x.val,y.val]) (h0 : v≠0) :
    v=vec 6 x.val ∨ v=vec 6 y.val ∨ v=vec 6 (x.val^^^y.val) := by
  rw [span_pair_eq,Submodule.mem_span_pair] at hv
  obtain ⟨a,b,he⟩ := hv
  rcases F2.eq_zero_or_eq_one a with ha | ha <;> rcases F2.eq_zero_or_eq_one b with hb | hb
  · simp only [ha,hb,zero_smul,add_zero] at he
    exact False.elim (h0 he.symm)
  · simp only [ha,hb,zero_smul,one_smul,zero_add] at he
    exact Or.inr (Or.inl he.symm)
  · simp only [ha,hb,zero_smul,one_smul,add_zero] at he
    exact Or.inl he.symm
  · simp only [ha,hb,one_smul] at he
    exact Or.inr (Or.inr (he.symm.trans (xor_vec_checked x y).symm))

theorem pairs_mem (a b : Fin 8) (ha : 0<a.val) (hb : 0<b.val) : (a.val,b.val)∈pairs := by
  apply List.mem_flatMap.2
  refine ⟨a.val,List.mem_filter.2 ⟨List.mem_range.2 a.isLt,decide_eq_true ha⟩,?_⟩
  exact List.mem_map.2 ⟨b.val,List.mem_filter.2 ⟨List.mem_range.2 b.isLt,decide_eq_true hb⟩,rfl⟩

theorem product_ne_zero {a b : V3} (ha : a≠0) (hb : b≠0) : productVector a b≠0 := by
  intro hz
  have hm : vecMulVec a b=0 := by
    ext i j
    have hh := congrFun hz (Fin.ofNat 9 (3*i.val+j.val))
    simpa only [GroupProjection.product_entry,Pi.zero_apply,Matrix.vecMulVec_apply,Matrix.zero_apply] using hh
  rcases Matrix.vecMulVec_eq_zero.1 hm with hh | hh
  · exact ha hh
  · exact hb hh

theorem product_mem_pairPoints (x y : Fin 64) (a b : V3) (ha : a≠0) (hb : b≠0)
    (h : sigma (productVector a b)∈spanL 6 [x.val,y.val]) :
    ∃ m∈pairPoints x.val y.val,productVector a b=vec 9 m := by
  obtain ⟨a,ha8,rfl⟩ := Sl3.exists_vec 3 a
  obtain ⟨b,hb8,rfl⟩ := Sl3.exists_vec 3 b
  have ha0 : 0<a := by
    by_contra hn
    have he : a=0 := by omega
    exact ha (he ▸ vec_zero 3)
  have hb0 : 0<b := by
    by_contra hn
    have he : b=0 := by omega
    exact hb (he ▸ vec_zero 3)
  have h0 : sigma (productVector (vec 3 a) (vec 3 b))≠0 := by
    intro hz
    exact product_ne_zero ha hb (product_zero_image _ _ hz)
  have he := nonzero_span_pair x y _ h h0
  have hcode : symCode (productCode a b)∈[x.val,y.val,x.val^^^y.val] := by
    have hs := sigma_code_checked ⟨a,ha8⟩ ⟨b,hb8⟩
    have hsb := symCode_bound ⟨a,ha8⟩ ⟨b,hb8⟩
    rcases he with he | he | he
    · have hc := Sl3.vec_injective_lt hsb x.isLt (hs.trans he)
      simp [hc]
    · have hc := Sl3.vec_injective_lt hsb y.isLt (hs.trans he)
      simp [hc]
    · have hc := Sl3.vec_injective_lt hsb (xor_bound x y) (hs.trans he)
      simp [hc]
  refine ⟨productCode a b,?_,(product_code_checked ⟨a,ha8⟩ ⟨b,hb8⟩).symm⟩
  apply List.mem_map.2
  exact ⟨(a,b),List.mem_filter.2 ⟨pairs_mem ⟨a,ha8⟩ ⟨b,hb8⟩ ha0 hb0,decide_eq_true hcode⟩,rfl⟩

end Sl3Rank.AltThree.FiveSpaces
#print axioms Sl3Rank.AltThree.FiveSpaces.product_mem_pairPoints
