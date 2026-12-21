import sl3_F_2.flag_near5_six_double_quotient18.P5Checks
import sl3_F_2.flag_near5_six_double_quotient18.P5Basis

namespace Sl3Rank.AltThree.FiveSpaces
open Matrix Bits Finset Superspaces Module
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Complete rank-five matrix-space classification. Zero and repeated supplied
rank-one generators are allowed; no catalogue premise is assumed. -/
theorem rank_five_cover {r : ℕ} (a c : Fin r → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=5) :
    ∃ m : Fin 7,∀ t,productVector (a t) (c t)=0 ∨
      ∃ v∈typePoints (m.val+1),productVector (a t) (c t)=vec 9 v := by
  classical
  let P := productSpan a c
  let f := sigma.domRestrict P
  let H := LinearMap.range f
  have hk : LinearMap.ker f=altSpace.comap P.subtype := by
    change (LinearMap.ker sigma).comap P.subtype=altSpace.comap P.subtype
    rw [sigma_ker]
  have hkdim : Module.finrank F2 (LinearMap.ker f)=3 := by
    rw [hk,(Submodule.comapSubtypeEquivOfLe hAlt).finrank_eq,alt_dimension]
  have hn := LinearMap.finrank_range_add_finrank_ker f
  have hH : Module.finrank F2 H=2 := by
    change Module.finrank F2 H+Module.finrank F2 (LinearMap.ker f)=Module.finrank F2 P at hn
    change Module.finrank F2 P=5 at hP
    omega
  obtain ⟨x,y,hxy⟩ := encoded_pair_cover H hH
  have hprod (t) (ht : productVector (a t) (c t)≠0) :
      ∃ v∈pairPoints x.val y.val,productVector (a t) (c t)=vec 9 v := by
    have ha : a t≠0 := by
      intro h
      apply ht
      rw [h]
      funext i
      exact zero_mul _
    have hc : c t≠0 := by
      intro h
      apply ht
      rw [h]
      funext i
      exact mul_zero _
    apply product_mem_pairPoints x y _ _ ha hc
    exact hxy ⟨⟨productVector (a t) (c t),Submodule.subset_span ⟨t,rfl⟩⟩,rfl⟩
  have hspan : P≤spanL 9 (pairPoints x.val y.val) := by
    apply Submodule.span_le.2
    rintro v ⟨t,rfl⟩
    change productVector (a t) (c t)∈spanL 9 (pairPoints x.val y.val)
    by_cases ht : productVector (a t) (c t)=0
    · rw [ht];exact Submodule.zero_mem _
    · obtain ⟨v,hv,he⟩ := hprod t ht
      rw [he]
      exact vec_mem_spanL hv
  have hd : 5≤rankRows 9 (pairPoints x.val y.val) := by
    have hh := Submodule.finrank_mono hspan
    rw [← rankRows_eq] at hh
    change Module.finrank F2 P≤rankRows 9 (pairPoints x.val y.val) at hh
    change Module.finrank F2 P=5 at hP
    omega
  rcases all_pair_results x y with hsmall | ⟨m,hm⟩
  · omega
  · refine ⟨m,?_⟩
    intro t
    by_cases ht : productVector (a t) (c t)=0
    · exact Or.inl ht
    · right
      rw [← hm]
      exact hprod t ht

end Sl3Rank.AltThree.FiveSpaces
#print axioms Sl3Rank.AltThree.FiveSpaces.rank_five_cover
