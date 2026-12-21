import sl3_F_2.rankone_group_projection_F2.Annihilators
import sl3_F_2.rankone_group_projection_F2.Products
import sl3_F_2.rankone_superspace_cardinality_F2.Main

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Bits Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Nine nonzero projected pair products, whose three opposite rows are
independent and whose two pair spaces contain Alt3, have rank six and
nine distinct product groups. -/
theorem nine_groups {κ : Type*} [Fintype κ] [DecidableEq κ]
    (f : Fin 9 → κ) (hf : Function.Surjective f) (a c : κ → V3) (b : Fin 9 → V3)
    (hnz : ∀ g,productVector (a g) (c g)≠0)
    (hAC : altSpace≤productSpan (fun t => a (f t)) (fun t => c (f t)))
    (hBA : altSpace≤productSpan b (fun t => a (f t)))
    (hB : Module.finrank F2 (Submodule.span F2 (Set.range b))=3)
    (hz : ∀ i j,∑ t : Fin 9,productVector (a (f t)) (c (f t)) i*b t j=0)
    (hinj : Function.Injective (fun g => productVector (a g) (c g))) :
    Module.finrank F2 (productSpan (fun t => a (f t)) (fun t => c (f t)))=6 ∧
      Fintype.card κ=9 := by
  classical
  let w : κ → V9 := fun g => productVector (a g) (c g)
  let P := productSpan (fun t => a (f t)) (fun t => c (f t))
  let H := Submodule.span F2 (Set.range (groupSums f b))
  let r := Module.finrank F2 P
  let k := Fintype.card κ
  have hP : P=Submodule.span F2 (Set.range w) := grouped_span f hf w
  have hr5 : 5≤r := productSpan_dim_ge_five _ _ hAC
  have hr6 : r≤6 := by
    have hh := slot_pair_rank_bound (fun t => w (f t)) b hB hz
    change r+3≤9 at hh
    omega
  have hrk : r≤k := by
    have hh := finrank_range_le_card (R := F2) (M := V9) w
    change Module.finrank F2 (Submodule.span F2 (Set.range w))≤k at hh
    rwa [← hP] at hh
  have hk9 : k≤9 := by
    have hh := Fintype.card_le_of_surjective f hf
    simpa only [Fintype.card_fin] using hh
  have hH : r+Module.finrank F2 H≤k := by
    have hh := groupSums_dimension f w b hz
    rwa [← hP] at hh
  have hk6 (hr : r=5) : k≤6 := by
    have hcard := dimension_five_rankOnePoints_le_six P hAC hr
    let e : κ → {v // v∈rankOnePoints P} := fun g =>
      ⟨w g,by
        apply mem_filter.2
        refine ⟨mem_univ _,hnz g,?_,a g,c g,rfl⟩
        rw [hP]
        exact Submodule.subset_span ⟨g,rfl⟩⟩
    have he : Function.Injective e := by
      intro g h he
      exact hinj (congrArg (fun x => x.val) he)
    have hh := Fintype.card_le_of_injective e he
    have hh' : k≤(rankOnePoints P).card := by simpa only [Fintype.card_coe] using hh
    omega
  have hknot5 : k≠5 := by
    intro hk
    have hHz : Module.finrank F2 H=0 := by omega
    have hbot : H=⊥ := Submodule.finrank_eq_zero.1 hHz
    have hsum (g : κ) : groupSums f b g=0 := by
      have hh : groupSums f b g∈H := Submodule.subset_span ⟨g,rfl⟩
      simpa only [hbot,Submodule.mem_bot] using hh
    have hh := linear_group_span_bound f hf (fun g => fixedRight (a g)) b hsum
    change Module.finrank F2 (productSpan b (fun t => a (f t)))+k≤9 at hh
    have hl := productSpan_dim_ge_five b (fun t => a (f t)) hBA
    omega
  have hkr : k≤7 → Module.finrank F2 H≤1 := by
    intro hk
    by_cases hr : r=5
    · have hk' := hk6 hr
      omega
    · omega
  have hknot67 : ¬(k=6 ∨ k=7) := by
    intro hk
    obtain ⟨u,v,hu,hv,huv,hker⟩ := two_annihilating_rows H (hkr (by omega))
    have hbnd := two_image_span_bound f hf (vec 3 u.val) (vec 3 v.val) b a hker
    have hfloor := ProjectedSpanFloors.two_row_floor u.val v.val hu u.isLt hv v.isLt huv
      b (fun t => a (f t)) hBA
    change 4≤Module.finrank F2 ((productSpan b (fun t => a (f t))).map
      (ProjectedSpanFloors.twoRowMap (vec 3 u.val) (vec 3 v.val))) at hfloor
    change Module.finrank F2 ((productSpan b (fun t => a (f t))).map
      (ProjectedSpanFloors.twoRowMap (vec 3 u.val) (vec 3 v.val)))+k≤9 at hbnd
    omega
  have hknot8 : k≠8 := by
    intro hk
    have hr : r=6 := by
      by_cases hr : r=5
      · have hh := hk6 hr
        omega
      · omega
    obtain ⟨u,hu,hker⟩ := one_annihilating_row H (by omega)
    have hbnd := one_image_span_bound f hf (vec 3 u.val) b a hker
    have hfloor := ProjectedSpanFloors.one_row_floor u.val hu u.isLt
      (productSpan b (fun t => a (f t))) hBA
    change Module.finrank F2 ((productSpan b (fun t => a (f t))).map
      (ProjectedSpanFloors.oneRowMap (vec 3 u.val)))+k≤9 at hbnd
    omega
  have hk : k=9 := by omega
  have hr : r=6 := by
    by_cases hr : r=5
    · have hh := hk6 hr
      omega
    · omega
  exact ⟨hr,hk⟩

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.nine_groups
