import sl3_F_2.flag_near5_eight_obstruction18.ActualImages

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits GroupProjection
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem choose_plane {ι : Type*} [Fintype ι] (f : ι → V3)
    (h : Module.finrank F2 (Submodule.span F2 (Set.range f))≤2) :
    ∃ a : Fin 7,∀ t,f t∈planeSpace a := by
  obtain ⟨row,hrow,hker⟩ := one_annihilating_row (Submodule.span F2 (Set.range f)) h
  let a : Fin 7 := ⟨row.val-1,by omega⟩
  have he : a.val+1=row.val := by dsimp [a];omega
  refine ⟨a,?_⟩
  intro t
  apply (plane_mem a _).2
  rw [he]
  exact hker (Submodule.subset_span ⟨t,rfl⟩)

end Sl3Rank.AltThree.PlaneGeometry

namespace Sl3Rank.Sl3.FlagEight
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry

theorem active_planes (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=8) (hc : D.wt3 (vec 8 1)=5) :
    ∃ a b : Fin 7,
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t∈planeSpace a) ∧
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.c t∈planeSpace b) := by
  have hr := FlagLine.canonical_active_ranks_ge_two D hD ha hc (by omega)
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hd := FlagSlack.active_defect FlagSix.canonicalFlag FlagSix.canonicalFlag_mem D.swap12 h12
  change 4+(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank+
    (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank≤D.wt2 (vec 8 1) at hd
  rw [hb] at hd
  have hdimA := FlagLine.active_quotient_rank D D.a
  have hdimC := FlagLine.active_quotient_rank D D.c
  obtain ⟨a,haP⟩ := choose_plane (fun t : activeSlots D.b (vec 8 1) => quotientRows*ᵥ D.a t) (hdimA.trans (by omega))
  obtain ⟨b,hbP⟩ := choose_plane (fun t : activeSlots D.b (vec 8 1) => quotientRows*ᵥ D.c t) (hdimC.trans (by omega))
  exact ⟨a,b,(fun t ht => haP ⟨t,ht⟩),(fun t ht => hbP ⟨t,ht⟩)⟩

end Sl3Rank.Sl3.FlagEight
#print axioms Sl3Rank.Sl3.FlagEight.active_planes
