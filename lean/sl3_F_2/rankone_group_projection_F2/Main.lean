import sl3_F_2.rankone_group_projection_F2.Nine

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Bits Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- The generic grouped-H reduction for the nine projected FLAG slots.
No separate distinct-product premise is assumed. -/
theorem pair_rank_six_and_injective (a b c : Fin 9 → V3)
    (hnz : ∀ t,productVector (a t) (c t)≠0)
    (hAC : altSpace≤productSpan a c) (hBA : altSpace≤productSpan b a)
    (hB : Module.finrank F2 (Submodule.span F2 (Set.range b))=3)
    (hz : ∀ i j,∑ t : Fin 9,productVector (a t) (c t) i*b t j=0) :
    Module.finrank F2 (productSpan a c)=6 ∧
      Function.Injective (fun t => productVector (a t) (c t)) := by
  classical
  let κ := Set.range (fun t => productVector (a t) (c t))
  letI : Fintype κ := Fintype.ofFinite κ
  let f : Fin 9 → κ := fun t => ⟨productVector (a t) (c t),⟨t,rfl⟩⟩
  have hf : Function.Surjective f := by
    rintro ⟨w,⟨t,rfl⟩⟩
    exact ⟨t,rfl⟩
  let pick := Function.surjInv hf
  let ag : κ → V3 := fun g => a (pick g)
  let cg : κ → V3 := fun g => c (pick g)
  have hp (g : κ) : productVector (ag g) (cg g)=g.val :=
    congrArg Subtype.val (Function.surjInv_eq hf g)
  have ha : (fun t => ag (f t))=a := by
    funext t
    exact (product_factors_unique (hnz (pick (f t))) (hp (f t))).1
  have hc : (fun t => cg (f t))=c := by
    funext t
    exact (product_factors_unique (hnz (pick (f t))) (hp (f t))).2
  have ha' (t : Fin 9) : ag (f t)=a t := congrFun ha t
  have hc' (t : Fin 9) : cg (f t)=c t := congrFun hc t
  have hg0 (g : κ) : productVector (ag g) (cg g)≠0 := hnz (pick g)
  have hinj : Function.Injective (fun g => productVector (ag g) (cg g)) := by
    intro g h he
    apply Subtype.ext
    simpa only [hp] using he
  have hzg : ∀ i j,∑ t : Fin 9,productVector (ag (f t)) (cg (f t)) i*b t j=0 := by
    simpa only [ha',hc'] using hz
  have hh := nine_groups f hf ag cg b hg0 (by simpa only [ha',hc'] using hAC)
    (by simpa only [ha'] using hBA) hB hzg hinj
  have hspan : productSpan (fun t => ag (f t)) (fun t => cg (f t))=productSpan a c :=
    congrArg₂ (fun (u v : Fin 9 → V3) => productSpan u v) ha hc
  refine ⟨?_,?_⟩
  · rw [← hspan]
    exact hh.1
  · have hbij : Function.Bijective f := (Fintype.bijective_iff_surjective_and_card f).2
      ⟨hf,by simpa only [Fintype.card_fin] using hh.2.symm⟩
    intro s t he
    apply hbij.1
    exact Subtype.ext he

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.pair_rank_six_and_injective
