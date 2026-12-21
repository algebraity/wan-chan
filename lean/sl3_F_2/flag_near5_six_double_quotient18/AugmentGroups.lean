import sl3_F_2.flag_near5_six_double_quotient18.GroupLabels

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset Bits FiveSpaces GroupProjection
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def extendSeven {V : Type*} (f : Fin 7 → V) (v : V) : Fin 8 → V := Fin.lastCases v f

theorem groupSums_extend (labels : Fin 7 → Option (Fin 6)) (e g : Fin 6) (v : Fin 7 → V3) (d : V3) :
    groupSums (extendSeven labels (some e)) (extendSeven v d) (some g)=
      (∑ t∈univ.filter (fun t => labels t=some g),v t)+(if g=e then d else 0) := by
  classical
  unfold groupSums
  rw [sum_filter,Fin.sum_univ_castSucc]
  simp only [extendSeven,Fin.lastCases_castSucc,Fin.lastCases_last,Option.some.injEq]
  rw [← sum_filter]
  simp only [eq_comm]

/-- The seven real slots and one distinguished product supply five mandatory
non-e groups, all with one common nonzero middle-factor sum. -/
theorem five_groups_exist (a b c : Fin 7 → V3) (α γ d : V3) (ha : α≠0) (hc : γ≠0)
    (hb : ∀ t,b t≠0)
    (hAlt : altSpace≤productSpan (extendSeven a α) (extendSeven c γ))
    (hrank : Module.finrank F2 (productSpan (extendSeven a α) (extendSeven c γ))=5)
    (hz : ∀ i : Fin 9,∀ j : Fin 3,∑ t : Fin 8,
      productVector (extendSeven a α t) (extendSeven c γ t) i*extendSeven b d t j=0) :
    ∃ m : Fin 7,∃ e : Fin 6,∃ labels : Fin 7 → Option (Fin 6),∃ h : V3,
      productVector α γ=typeVector m e ∧
      (∀ t,productVector (a t) (c t)=typeOrZero m (labels t)) ∧ h≠0 ∧
      ∀ g,g≠e → (∑ t∈univ.filter (fun t => labels t=some g),b t)=h := by
  classical
  obtain ⟨m,hm⟩ := rank_five_cover (extendSeven a α) (extendSeven c γ) hAlt hrank
  have hR (t : Fin 7) := hm t.castSucc
  simp only [extendSeven,Fin.lastCases_castSucc] at hR
  have hE : ∃ v∈typePoints (m.val+1),productVector α γ=Bits.vec 9 v := by
    have hh := hm (Fin.last 7)
    simp only [extendSeven,Fin.lastCases_last] at hh
    exact hh.resolve_left (FiveSpaces.product_ne_zero ha hc)
  obtain ⟨e,labels,he,hlabels⟩ := choose_labels m a c α γ ha hc hR hE
  have hfamily (t : Fin 8) : productVector (extendSeven a α t) (extendSeven c γ t)=
      typeOrZero m (extendSeven labels (some e) t) := by
    refine Fin.lastCases ?_ (fun u => ?_) t
    · exact he
    · simpa only [extendSeven,Fin.lastCases_castSucc] using hlabels u
  have hzero (i : Fin 9) (j : Fin 3) : ∑ t : Fin 8,
      typeOrZero m (extendSeven labels (some e) t) i*extendSeven b d t j=0 := by
    simp_rw [← hfamily]
    exact hz i j
  obtain ⟨h,hcoeff⟩ := all_group_coefficients_equal m (extendSeven labels (some e)) (extendSeven b d) hzero
  have hsum (g) (hg : g≠e) : (∑ t∈univ.filter (fun t => labels t=some g),b t)=h := by
    have hh := hcoeff g
    rw [groupSums_extend,if_neg hg,add_zero] at hh
    exact hh
  have htype : (fun t => productVector (extendSeven a α t) (extendSeven c γ t))=extendTypes m e labels := by
    funext t
    refine Fin.lastCases ?_ (fun u => ?_) t
    · exact he
    · simpa only [extendSeven,Fin.lastCases_castSucc,extendTypes] using hlabels u
  have hr : Module.finrank F2 (Submodule.span F2 (Set.range (extendTypes m e labels)))=5 := by
    rw [← htype]
    exact hrank
  have hnonzero := common_sum_nonzero labels e b hb h hsum (rank_requires_four_groups m e labels hr)
  exact ⟨m,e,labels,h,he,hlabels,hnonzero,hsum⟩

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.five_groups_exist
