import sl3_F_2.flag_near5_six_double_quotient18.ActualRankFive
import sl3_F_2.flag_near5_six_double_quotient18.GroupedQuotient

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour AltThree AltThree.DoubleQuotient
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem full_ab_alt_space (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    altSpace≤productSpan (fun t => quotientRows*ᵥ D.a t) (fun t => quotientRows*ᵥ D.b t) := by
  let E := D.swap23.swap12.map sliceRows quotientRows quotientRows
  have hE : E.eval=tensor := by
    rw [Decomp.eval_map,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq,slice_tensor_checked]
  exact tensor_alt_contained E hE

theorem full_cb_alt_space (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    altSpace≤productSpan (fun t => quotientRows*ᵥ D.c t) (fun t => quotientRows*ᵥ D.b t) := by
  let E := D.swap23.map sliceRows quotientRows quotientRows
  have hE : E.eval=tensor := by
    rw [Decomp.eval_map,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,slice_tensor_checked]
  exact tensor_alt_contained E hE

/-- After killing the active opposite line, every I and K contribution
vanishes. All remaining full-factor freedom is retained on the seven R slots. -/
theorem actual_quotient_containment (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5)
    (f : Fin 18 → Fin 8 → F2) (α : V3)
    (hAlt : altSpace≤productSpan (fun t => quotientRows*ᵥ f t) (fun t => quotientRows*ᵥ D.b t))
    (hK : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ f t=0 ∨ quotientRows*ᵥ f t=α)
    (a b : ℕ) (hline : quotient a*ᵥ α=0) :
    altSpace.map (doubleMap a b)≤Submodule.span F2 (Set.range fun t : Fin 7 =>
      doubleMap a b (productVector (quotientRows*ᵥ f (remainingEquiv D hD ha hb hc t)) (bR D hD ha hb hc t))) := by
  let Rspace := Submodule.span F2 (Set.range fun t : Fin 7 =>
    doubleMap a b (productVector (quotientRows*ᵥ f (remainingEquiv D hD ha hb hc t)) (bR D hD ha hb hc t)))
  change altSpace.map (doubleMap a b)≤Rspace
  apply le_trans (Submodule.map_mono hAlt)
  rw [Submodule.map_le_iff_le_comap]
  apply Submodule.span_le.2
  rintro z ⟨t,rfl⟩
  change doubleMap a b (productVector (quotientRows*ᵥ f t) (quotientRows*ᵥ D.b t))∈Rspace
  rw [doubleMap_product]
  by_cases hI : t∈activeSlots D.a (vec 8 1)
  · rw [quotient_zero_on_I D hD ha hc t hI,Matrix.mulVec_zero]
    have hz : productTwo (quotient a*ᵥ (quotientRows*ᵥ f t)) 0=0 := by funext k;exact mul_zero _
    rw [hz]
    exact Submodule.zero_mem _
  · by_cases hKt : t∈activeSlots D.b (vec 8 1)
    · have hz : quotient a*ᵥ (quotientRows*ᵥ f t)=0 := by
        rcases hK t hKt with he | he
        · rw [he,Matrix.mulVec_zero]
        · rw [he,hline]
      rw [hz]
      have he : productTwo 0 (quotient b*ᵥ (quotientRows*ᵥ D.b t))=0 := by funext k;exact zero_mul _
      rw [he]
      exact Submodule.zero_mem _
    · have hR : t∈remainingSlots D (vec 8 1) := mem_sdiff.2 ⟨mem_univ _,by simpa only [mem_union,not_or] using And.intro hI hKt⟩
      obtain ⟨u,hu⟩ := (remainingEquiv D hD ha hb hc).surjective ⟨t,hR⟩
      have huval : (remainingEquiv D hD ha hb hc u : Fin 18)=t := congrArg Subtype.val hu
      apply Submodule.subset_span
      refine ⟨u,?_⟩
      change doubleMap a b (productVector (quotientRows*ᵥ f (remainingEquiv D hD ha hb hc u)) (bR D hD ha hb hc u))=productTwo _ _
      rw [doubleMap_product]
      simp only [bR,huval]

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.actual_quotient_containment
