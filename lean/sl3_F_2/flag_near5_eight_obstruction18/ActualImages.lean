import sl3_F_2.flag_near5_eight_obstruction18.AnnForces
import sl3_F_2.flag_near5_line_block18.BSpan

namespace Sl3Rank.Sl3.FlagEight
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- An annihilating row of the remaining middle factors forces the active
opposite plane to be precisely its orthogonal plane. -/
theorem annihilator_forces_plane (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (P : Submodule F2 V3) (hP : Module.finrank F2 P=2)
    (hK : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t∈P)
    (r : Fin 7) (hR : ∀ t,vec 3 (r.val+1) ⬝ᵥ FlagLine.bR D hD ha hc t=0) : planeSpace r=P := by
  let E := productSpan (fun t => quotientRows*ᵥ D.b t) (fun t => quotientRows*ᵥ D.a t)
  have hAlt : altSpace≤E := FlagLine.full_ba_alt_space D hD
  have him : E.map (ProjectedSpanFloors.oneRowMap (vec 3 (r.val+1)))≤P := by
    rw [Submodule.map_le_iff_le_comap]
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change ProjectedSpanFloors.oneRowMap (vec 3 (r.val+1))
      (productVector (quotientRows*ᵥ D.b t) (quotientRows*ᵥ D.a t))∈P
    rw [ProjectedSpanFloors.oneRowMap_product]
    by_cases hI : t∈activeSlots D.a (vec 8 1)
    · rw [quotient_zero_on_I D hD ha hc t hI]
      simp only [dotProduct_zero,zero_smul]
      exact Submodule.zero_mem _
    · by_cases hKt : t∈activeSlots D.b (vec 8 1)
      · exact Submodule.smul_mem P _ (hK t hKt)
      · have htR : t∈remainingSlots D (vec 8 1) := mem_sdiff.2 ⟨mem_univ _,by simpa only [mem_union,not_or] using And.intro hI hKt⟩
        obtain ⟨u,hu⟩ := (FlagLine.remainingEquiv D hD ha hc).surjective ⟨t,htR⟩
        have huv : (FlagLine.remainingEquiv D hD ha hc u : Fin 18)=t := congrArg Subtype.val hu
        have heq : FlagLine.bR D hD ha hc u=quotientRows*ᵥ D.b t := by simp only [FlagLine.bR,huv]
        have hz := hR u
        rw [heq] at hz
        rw [hz,zero_smul]
        exact Submodule.zero_mem _
  exact one_row_plane_equality P hP r ((Submodule.map_mono hAlt).trans him)

theorem proper_remaining_plane (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (P : Submodule F2 V3) (hP : Module.finrank F2 P=2)
    (hK : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t∈P)
    (hR : Module.finrank F2 (Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc)))≤2) :
    Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=P := by
  apply fixed_annihilator_plane _ P hP hR
  intro r hAnn
  apply annihilator_forces_plane D hD ha hc P hP hK r
  intro t
  exact hAnn _ (Submodule.subset_span ⟨t,rfl⟩)

end Sl3Rank.Sl3.FlagEight
#print axioms Sl3Rank.Sl3.FlagEight.proper_remaining_plane
