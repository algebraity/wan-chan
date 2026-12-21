import sl3_F_2.flag_near5_six_double_quotient18.P5Generic
import sl3_F_2.flag_near5_six_double_quotient18.P5Relations

namespace Sl3Rank.AltThree.FiveSpaces
open Matrix Bits Finset Superspaces
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem productCode_bound : ∀ a b : Fin 8,productCode a.val b.val<512 := by decide +kernel

theorem type_bounds : ∀ m : Fin 7,((typePoints (m.val+1)).all fun v => decide (v<512))=true := by
  decide +kernel

theorem rank_five_space {r : ℕ} (a c : Fin r → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=5) :
    ∃ m : Fin 7,productSpan a c=spanL 9 (typePoints (m.val+1)) := by
  obtain ⟨m,hm⟩ := rank_five_cover a c hAlt hP
  have hs : productSpan a c≤spanL 9 (typePoints (m.val+1)) := by
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change productVector (a t) (c t)∈spanL 9 (typePoints (m.val+1))
    rcases hm t with hz | ⟨v,hv,he⟩
    · rw [hz];exact Submodule.zero_mem _
    · rw [he];exact vec_mem_spanL hv
  have ht : Module.finrank F2 (spanL 9 (typePoints (m.val+1)))=5 := by
    rw [← rankRows_eq]
    exact (type_size m).2.2
  exact ⟨m,Submodule.eq_of_le_of_finrank_eq hs (hP.trans ht.symm)⟩

/-- In a rank-five rank-one-spanned superspace of Alt3, no nonzero
rank-one generator has equal binary factors. -/
theorem distinct_factors {r : ℕ} (a c : Fin r → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=5)
    (t : Fin r) (ha : a t≠0) (hc : c t≠0) : a t≠c t := by
  intro he
  obtain ⟨m,hm⟩ := rank_five_cover a c hAlt hP
  rcases hm t with hz | ⟨v,hv,hvec⟩
  · exact product_ne_zero ha hc hz
  · have hcode : ∃ k : Fin 8,a t=vec 3 k.val := by
      obtain ⟨k,hk,he⟩ := Sl3.exists_vec 3 (a t)
      exact ⟨⟨k,hk⟩,he.symm⟩
    obtain ⟨k,hk⟩ := hcode
    have hv512 : v<512 := of_decide_eq_true (List.all_eq_true.1 (type_bounds m) v hv)
    rw [← he,hk] at hvec
    have hv' : productCode k.val k.val=v := Sl3.vec_injective_lt (productCode_bound k k) hv512
      ((product_code_checked k k).trans hvec)
    exact equal_factors_excluded m k (hv' ▸ hv)

end Sl3Rank.AltThree.FiveSpaces
#print axioms Sl3Rank.AltThree.FiveSpaces.distinct_factors

#print axioms Sl3Rank.AltThree.FiveSpaces.rank_five_space
