import sl3_F_2.flag_near5_six_double_quotient18.ActualSums
import sl3_F_2.flag_near5_tight_four_obstruction18.FactorSpan

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem full_ba_alt_space (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    altSpace≤productSpan (fun t => quotientRows*ᵥ D.b t) (fun t => quotientRows*ᵥ D.a t) := by
  let E := D.swap12.swap23.swap12.map sliceRows quotientRows quotientRows
  have hE : E.eval=tensor := by
    rw [Decomp.eval_map,Decomp.eval_swap12,Decomp.eval_swap23,Decomp.eval_swap12,hD,
      tau_isSymm.swap12_eq,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq,slice_tensor_checked]
  exact tensor_alt_contained E hE

theorem bR_span_three (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5)
    (α : V3) (hK : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α) :
    Module.finrank F2 (Submodule.span F2 (Set.range (bR D hD ha hb hc)))=3 := by
  classical
  let H := Submodule.span F2 (Set.range (bR D hD ha hb hc))
  let P := productSpan (fun t => quotientRows*ᵥ D.b t) (fun t => quotientRows*ᵥ D.a t)
  have hAlt : altSpace≤P := full_ba_alt_space D hD
  have hdim : Module.finrank F2 H≤3 := by
    have hh := Submodule.finrank_mono (show H≤⊤ from le_top)
    simpa only [finrank_top,Module.finrank_pi,Fintype.card_fin] using hh
  by_contra hn
  change Module.finrank F2 H≠3 at hn
  have hsmall : Module.finrank F2 H≤2 := by omega
  obtain ⟨row,hrow,hker⟩ := GroupProjection.one_annihilating_row H hsmall
  let L := Submodule.span F2 ({α} : Set V3)
  have him : P.map (ProjectedSpanFloors.oneRowMap (vec 3 row.val))≤L := by
    rw [Submodule.map_le_iff_le_comap]
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change ProjectedSpanFloors.oneRowMap (vec 3 row.val)
      (productVector (quotientRows*ᵥ D.b t) (quotientRows*ᵥ D.a t))∈L
    rw [ProjectedSpanFloors.oneRowMap_product]
    by_cases hI : t∈activeSlots D.a (vec 8 1)
    · rw [quotient_zero_on_I D hD ha hc t hI]
      simp only [dotProduct_zero,zero_smul]
      exact Submodule.zero_mem _
    · by_cases hKt : t∈activeSlots D.b (vec 8 1)
      · rcases hK t hKt with hz | he
        · rw [hz,smul_zero];exact Submodule.zero_mem _
        · rw [he]
          exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton α))
      · have hR : t∈remainingSlots D (vec 8 1) := mem_sdiff.2 ⟨mem_univ _,by simpa only [mem_union,not_or] using And.intro hI hKt⟩
        obtain ⟨u,hu⟩ := (remainingEquiv D hD ha hb hc).surjective ⟨t,hR⟩
        have huval : (remainingEquiv D hD ha hb hc u : Fin 18)=t := congrArg Subtype.val hu
        have hv := hker (Submodule.subset_span ⟨u,rfl⟩)
        change vec 3 row.val ⬝ᵥ bR D hD ha hb hc u=0 at hv
        have heq : bR D hD ha hb hc u=quotientRows*ᵥ D.b t := by simp only [bR,huval]
        rw [heq] at hv
        rw [hv,zero_smul]
        exact Submodule.zero_mem _
  have hL : Module.finrank F2 L≤1 := by
    have hh := finrank_range_le_card (R := F2) (fun _ : Fin 1 => α)
    have he : Set.range (fun _ : Fin 1 => α)=({α} : Set V3) := by ext v;simp
    change Module.finrank F2 (Submodule.span F2 (Set.range (fun _ : Fin 1 => α)))≤1 at hh
    rwa [he] at hh
  have hlo := ProjectedSpanFloors.one_row_floor row.val hrow row.isLt P hAlt
  have hup := (Submodule.finrank_mono him).trans hL
  omega

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.bR_span_three
