import sl3_F_2.flag_near5_six_double_quotient18.GenericGroups

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset Bits FiveSpaces GroupProjection
set_option maxHeartbeats 3500000
set_option maxRecDepth 100000

/-- Classifier plus two quotient dimensions excludes the complete seven-slot
projection, retaining zero products and every unnamed slot. -/
theorem seven_impossible (a b c : Fin 7 → V3) (α γ d : V3) (ha : α≠0) (hc : γ≠0)
    (hb : ∀ t,b t≠0)
    (hAlt : altSpace≤productSpan (extendSeven a α) (extendSeven c γ))
    (hrank : Module.finrank F2 (productSpan (extendSeven a α) (extendSeven c γ))=5)
    (hz : ∀ i : Fin 9,∀ j : Fin 3,∑ t : Fin 8,
      productVector (extendSeven a α t) (extendSeven c γ t) i*extendSeven b d t j=0)
    (hAB : ∀ u v : Fin 7,quotient (u.val+1)*ᵥ α=0 →
      altSpace.map (doubleMap (u.val+1) (v.val+1))≤Submodule.span F2 (Set.range fun t =>
        doubleMap (u.val+1) (v.val+1) (productVector (a t) (b t))))
    (hCB : ∀ u v : Fin 7,quotient (u.val+1)*ᵥ γ=0 →
      altSpace.map (doubleMap (u.val+1) (v.val+1))≤Submodule.span F2 (Set.range fun t =>
        doubleMap (u.val+1) (v.val+1) (productVector (c t) (b t)))) : False := by
  classical
  have hneq : α≠γ := by
    have hh := distinct_factors (extendSeven a α) (extendSeven c γ) hAlt hrank (Fin.last 7)
    simpa only [extendSeven,Fin.lastCases_last] using hh ha hc
  obtain ⟨m,e,labels,h,he,hp,hn,hs⟩ := five_groups_exist a b c α γ d ha hc hb hAlt hrank hz
  obtain ⟨hf,hs',A,C,hfixed⟩ := restricted_groups m e labels a b c h hn hp hs
  obtain ⟨u,hu⟩ := nonzero_vec_three α ha
  obtain ⟨v,hv⟩ := nonzero_vec_three h hn
  obtain ⟨w,hw⟩ := nonzero_vec_three γ hc
  have hsum : ∀ g : Other e,∑ t∈univ.filter (fun t => restrictLabels e labels t=some g),b t=vec 3 (v.val+1) := by
    intro g
    rw [hs',hv]
  have hlineu : quotient (u.val+1)*ᵥ α=0 := by
    rw [← hu]
    exact (quotient_kernel_checked u ⟨u.val+1,by omega⟩).2 (Or.inr rfl)
  have hlinew : quotient (w.val+1)*ᵥ γ=0 := by
    rw [← hw]
    exact (quotient_kernel_checked w ⟨w.val+1,by omega⟩).2 (Or.inr rfl)
  have huv := named_groups_force_equal_line (other_card e) u v a b (restrictLabels e labels) hf A
    (fun g t ht => (hfixed g t ht).1) hsum (hAB u v hlineu)
  have hwv := named_groups_force_equal_line (other_card e) w v c b (restrictLabels e labels) hf C
    (fun g t ht => (hfixed g t ht).2) hsum (hCB w v hlinew)
  apply hneq
  calc
    α=vec 3 (u.val+1) := hu.symm
    _=vec 3 (v.val+1) := congrArg (fun k : Fin 7 => vec 3 (k.val+1)) huv
    _=vec 3 (w.val+1) := congrArg (fun k : Fin 7 => vec 3 (k.val+1)) hwv.symm
    _=γ := hw

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.seven_impossible
