import sl3_F_2.triangle_free_min6_residual18.Parity

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 2400000

noncomputable def coordinateEquiv {α β : Type*} (e : α ≃ β) : (β → F2) ≃ₗ[F2] (α → F2) where
  toFun f a := f (e a)
  invFun f b := f (e.symm b)
  left_inv f := by funext b;exact congrArg f (e.apply_symm_apply b)
  right_inv f := by funext a;exact congrArg f (e.symm_apply_apply a)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

noncomputable def canonicalResidual (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2)
    (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0}) : (Fin 8 → F2) →ₗ[F2] (Fin 12 → F2) :=
  (coordinateEquiv e).toLinearMap.comp (residualMap f c)

theorem canonicalResidual_self (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2)
    (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0}) : canonicalResidual f c e c=0 := by
  unfold canonicalResidual
  rw [LinearMap.comp_apply,residualMap_self,map_zero]

theorem canonicalResidual_finrank (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (c : Fin 8 → F2) (hc : weight f c=6)
    (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0}) :
    Module.finrank F2 (LinearMap.range (canonicalResidual f c e))=7 := by
  unfold canonicalResidual
  rw [LinearMap.range_comp,LinearEquiv.finrank_map_eq]
  exact residualMap_range_finrank f hmin c hc

theorem canonicalResidual_weight (f : Fin 18 → Fin 8 → F2) (c x : Fin 8 → F2)
    (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0}) :
    supportWeight (canonicalResidual f c e x)=residualWeight f c x := by
  classical
  unfold supportWeight residualWeight
  apply card_bij (fun j _ => (e j).val)
  · intro j hj
    exact mem_filter.2 ⟨mem_univ _,(e j).property,(mem_filter.1 hj).2⟩
  · intro i hi j hj he
    exact e.injective (Subtype.ext he)
  · intro t ht
    obtain ⟨_,hc,hx⟩ := mem_filter.1 ht
    refine ⟨e.symm ⟨t,hc⟩,?_,?_⟩
    · apply mem_filter.2
      refine ⟨mem_univ _,?_⟩
      change f (e (e.symm ⟨t,hc⟩)).val ⬝ᵥ x=1
      rw [e.apply_symm_apply]
      exact hx
    · exact congrArg Subtype.val (e.apply_symm_apply ⟨t,hc⟩)

theorem canonicalResidual_minimum (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f)
    (c : Fin 8 → F2) (hc : weight f c=6)
    (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0}) :
    ∀ v∈LinearMap.range (canonicalResidual f c e),v≠0 → 4≤supportWeight v := by
  intro v hv hv0
  obtain ⟨x,rfl⟩ := hv
  have hx0 : x≠0 := by intro he;rw [he,map_zero] at hv0;exact hv0 rfl
  have hxc : x≠c := by intro he;rw [he,canonicalResidual_self] at hv0;exact hv0 rfl
  rw [canonicalResidual_weight]
  exact residual_minimum_four f hmin hno c hc x hx0 hxc

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.canonicalResidual_minimum
