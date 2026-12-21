import sl3_F_2.flag_near5_tight_four_obstruction18.Canonical

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2000000

/-- An Alt3-containing pair span is concise in each displayed factor. -/
theorem first_factor_span_three {r : ℕ} (b c : Fin r → AltThree.V3)
    (hAlt : AltThree.altSpace≤AltThree.productSpan b c) :
    Module.finrank F2 (Submodule.span F2 (Set.range b))=3 := by
  classical
  let H := Submodule.span F2 (Set.range b)
  have hdim : Module.finrank F2 H≤3 := by
    have hh := Submodule.finrank_mono (show H≤⊤ from le_top)
    simpa only [finrank_top,Module.finrank_pi,Fintype.card_fin] using hh
  by_contra hn
  change Module.finrank F2 H≠3 at hn
  have hsmall : Module.finrank F2 H≤2 := by omega
  obtain ⟨a,ha,hker⟩ := AltThree.GroupProjection.one_annihilating_row H hsmall
  have him : (AltThree.productSpan b c).map (AltThree.ProjectedSpanFloors.oneRowMap (vec 3 a.val))=⊥ := by
    apply le_antisymm _ bot_le
    rw [Submodule.map_le_iff_le_comap]
    apply Submodule.span_le.2
    rintro w ⟨t,rfl⟩
    change AltThree.ProjectedSpanFloors.oneRowMap (vec 3 a.val) (AltThree.productVector (b t) (c t))=0
    rw [AltThree.ProjectedSpanFloors.oneRowMap_product]
    have hz := hker (Submodule.subset_span ⟨t,rfl⟩)
    change vec 3 a.val ⬝ᵥ b t=0 at hz
    rw [hz,zero_smul]
  have hf := AltThree.ProjectedSpanFloors.one_row_floor a.val ha a.isLt (AltThree.productSpan b c) hAlt
  rw [him,finrank_bot] at hf
  omega

theorem nonzero_product {a c : AltThree.V3} (ha : a≠0) (hc : c≠0) :
    AltThree.productVector a c≠0 := by
  intro hz
  have hm : vecMulVec a c=0 := by
    ext i j
    have hh := congrFun hz (Fin.ofNat 9 (3*i.val+j.val))
    simpa only [AltThree.GroupProjection.product_entry,Pi.zero_apply,Matrix.vecMulVec_apply,Matrix.zero_apply] using hh
  rcases Matrix.vecMulVec_eq_zero.1 hm with hh | hh
  · exact ha hh
  · exact hc hh

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.first_factor_span_three
#print axioms Sl3Rank.Sl3.FlagFour.nonzero_product
