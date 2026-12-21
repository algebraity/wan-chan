import sl3_F_2.flag_near5_six_double_quotient18.GroupCounts
import sl3_F_2.flag_near5_six_double_quotient18.P5Factors

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset Bits FiveSpaces Superspaces Sat
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem type_index (m : Fin 7) (v : ℕ) (hv : v∈typePoints (m.val+1)) :
    ∃ i : Fin 6,vec 9 v=typeVector m i := by
  obtain ⟨i,hi,he⟩ := List.getElem_of_mem hv
  have hi6 : i<6 := by rw [← (type_size m).1];exact hi
  refine ⟨⟨i,hi6⟩,?_⟩
  simp only [typeVector]
  rw [getD_of_lt _ 0 hi,he]

theorem type_nonzero_checked : ∀ m : Fin 7,∀ i : Fin 6,typeVector m i≠0 := by decide +kernel

/-- Labels cover every seven-slot product, including zero products, and one
separate distinguished nonzero product. No factor distinctness is assumed. -/
theorem choose_labels (m : Fin 7) (a c : Fin 7 → V3) (α γ : V3)
    (ha : α≠0) (hc : γ≠0)
    (hR : ∀ t,productVector (a t) (c t)=0 ∨ ∃ v∈typePoints (m.val+1),productVector (a t) (c t)=vec 9 v)
    (hE : ∃ v∈typePoints (m.val+1),productVector α γ=vec 9 v) :
    ∃ e : Fin 6,∃ labels : Fin 7 → Option (Fin 6),
      productVector α γ=typeVector m e ∧ ∀ t,productVector (a t) (c t)=typeOrZero m (labels t) := by
  classical
  obtain ⟨v,hv,he⟩ := hE
  obtain ⟨e,he'⟩ := type_index m v hv
  have hex (t : Fin 7) : ∃ g : Option (Fin 6),productVector (a t) (c t)=typeOrZero m g := by
    rcases hR t with hz | ⟨v,hv,he⟩
    · exact ⟨none,hz⟩
    · obtain ⟨i,hi⟩ := type_index m v hv
      exact ⟨some i,he.trans hi⟩
  choose labels hlabels using hex
  exact ⟨e,labels,he.trans he',hlabels⟩

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.choose_labels
