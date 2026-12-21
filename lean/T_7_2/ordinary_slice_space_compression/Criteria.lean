import T_7_2.ordinary_slice_space_compression.Core

open Module
namespace TanukiT72.OrdinarySliceSpaceCompression
noncomputable section
set_option maxHeartbeats 0
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
variable {A B C : Type*} [Fintype A] [Fintype B] [Fintype C]

theorem bound_mono (T : A → B → C → F2) {n m : Nat}
    (h : OrdinaryBound T n) (hn : n≤m) : OrdinaryBound T m := by
  obtain ⟨r,hr,a,b,c,he⟩ := h
  exact ⟨r,hr.trans hn,a,b,c,he⟩

/-- The flattening lower bound is attained exactly when its slice space is
    spanned by actual nonzero rank-one matrices. -/
theorem ordinary_dimension_iff (T : A → B → C → F2) :
    OrdinaryBound T (dimension T) ↔ rankOneClosure (sliceSpace T)=sliceSpace T := by
  constructor
  · rintro ⟨r,hr,a,b,c,h⟩
    have hw := formula_contains_slices T a b c h
    have hd : finrank F2 (formulaSpace b c)≤r := by simpa using formula_dimension_le b c
    have he := Submodule.eq_of_le_of_finrank_le hw (hd.trans hr)
    rw [he]
    exact formula_space_closed b c
  · intro h
    exact construct_in_space T (sliceSpace T) (by rw [h])

/-- The extra direction can be selected from the actual summands of the supplied
    formula, which makes factor-support restrictions complete. -/
theorem formula_near_dimension {r : Nat} (T : A → B → C → F2)
    (a : Fin r → A → F2) (b : Fin r → B → F2) (c : Fin r → C → F2)
    (h : Exact T a b c) (hr : r≤dimension T+1) :
    rankOneClosure (sliceSpace T)=sliceSpace T ∨
    ∃ s : Fin r, RankOne (dyad (b s) (c s)) ∧ dyad (b s) (c s)∉sliceSpace T ∧
      sliceSpace T≤rankOneClosure
        (sliceSpace T ⊔ Submodule.span F2 {dyad (b s) (c s)}) := by
  classical
  have hw := formula_contains_slices T a b c h
  have hd : finrank F2 (formulaSpace b c)≤r := by simpa using formula_dimension_le b c
  by_cases heq : sliceSpace T=formulaSpace b c
  · left
    rw [heq]
    exact formula_space_closed b c
  · have hex : ∃ s : Fin r, dyad (b s) (c s)∉sliceSpace T := by
      by_contra hn
      have hh : formulaSpace b c≤sliceSpace T := by
        apply Submodule.span_le.mpr
        rintro D ⟨s,rfl⟩
        exact not_not.mp (fun hs => hn ⟨s,hs⟩)
      exact heq (le_antisymm hw hh)
    obtain ⟨s,hs⟩ := hex
    let D := dyad (b s) (c s)
    have hn : D≠0 := by
      intro hz
      apply hs
      rw [show dyad (b s) (c s)=0 from hz]
      exact Submodule.zero_mem _
    have hY : sliceSpace T ⊔ Submodule.span F2 {D}≤formulaSpace b c := by
      apply sup_le hw
      apply Submodule.span_le.mpr
      intro E hE
      obtain rfl := Set.mem_singleton_iff.mp hE
      exact Submodule.subset_span ⟨s,rfl⟩
    have hyDim : finrank F2
        (sliceSpace T ⊔ Submodule.span F2 {D} : Submodule F2 (Mat B C))=dimension T+1 :=
      Submodule.finrank_sup_span_singleton hs
    have hyEq : (sliceSpace T ⊔ Submodule.span F2 {D})=formulaSpace b c :=
      Submodule.eq_of_le_of_finrank_le hY (by rw [hyDim]; exact hd.trans hr)
    right
    refine ⟨s,⟨hn,⟨b s,c s,rfl⟩⟩,hs,?_⟩
    rw [hyEq,formula_space_closed]
    exact hw

/-- With one extra summand, exactly one actual dyad outside the slice space is
    sufficient. The dyad's factors are independent. -/
theorem ordinary_dimension_add_one_iff (T : A → B → C → F2) :
    OrdinaryBound T (dimension T+1) ↔
      rankOneClosure (sliceSpace T)=sliceSpace T ∨
      ∃ D : Mat B C, RankOne D ∧ D∉sliceSpace T ∧
        sliceSpace T≤rankOneClosure (sliceSpace T ⊔ Submodule.span F2 {D}) := by
  classical
  constructor
  · rintro ⟨r,hr,a,b,c,h⟩
    rcases formula_near_dimension T a b c h hr with hd|⟨s,hD,hout,hW⟩
    · exact Or.inl hd
    · exact Or.inr ⟨dyad (b s) (c s),hD,hout,hW⟩
  · rintro (hdirect|⟨D,hD,hout,hW⟩)
    · exact bound_mono T ((ordinary_dimension_iff T).mpr hdirect) (Nat.le_succ _)
    · have h := construct_in_space T (sliceSpace T ⊔ Submodule.span F2 {D}) hW
      simpa only [Submodule.finrank_sup_span_singleton hout,dimension] using h

#print axioms ordinary_dimension_iff
#print axioms formula_near_dimension
#print axioms ordinary_dimension_add_one_iff
end
end TanukiT72.OrdinarySliceSpaceCompression
