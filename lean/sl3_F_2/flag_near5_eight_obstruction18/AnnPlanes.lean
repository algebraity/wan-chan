import sl3_F_2.flag_near5_eight_obstruction18.PlaneProducts

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits ProjectedSpanFloors
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem plane_union_checked : ∀ a b : Fin 7,a≠b → rankRows 3 (planeCodes a++planeCodes b)=3 := by decide +kernel

theorem one_row_checked : ∀ a : Fin 7,(altCodes.all fun m =>
    decide (vec 3 (a.val+1) ⬝ᵥ oneRowMap (vec 3 (a.val+1)) (vec 9 m)=0))=true := by decide +kernel

theorem plane_unique (a b : Fin 7) (h : planeSpace a=planeSpace b) : a=b := by
  by_contra hn
  have he : spanL 3 (planeCodes a++planeCodes b)=planeSpace a := by
    rw [spanL_append]
    change planeSpace a⊔planeSpace b=planeSpace a
    rw [h,sup_idem]
  have hh := plane_union_checked a b hn
  rw [rankRows_eq,he,plane_dim] at hh
  omega

theorem one_row_image (a : Fin 7) : altSpace.map (oneRowMap (vec 3 (a.val+1)))=planeSpace a := by
  have hs : altSpace.map (oneRowMap (vec 3 (a.val+1)))≤planeSpace a := by
    rw [Submodule.map_le_iff_le_comap]
    apply spanL_le_iff.2
    intro m hm
    apply (plane_mem a _).2
    exact of_decide_eq_true (List.all_eq_true.1 (one_row_checked a) m hm)
  have hl := one_row_floor (a.val+1) (by omega) (by omega) altSpace le_rfl
  have hu := Submodule.finrank_mono hs
  rw [plane_dim] at hu
  apply Submodule.eq_of_le_of_finrank_eq hs
  rw [plane_dim]
  omega

theorem one_row_plane_equality (P : Submodule F2 V3) (hP : Module.finrank F2 P=2)
    (a : Fin 7) (h : altSpace.map (oneRowMap (vec 3 (a.val+1)))≤P) : planeSpace a=P := by
  rw [one_row_image] at h
  exact Submodule.eq_of_le_of_finrank_eq h ((plane_dim a).trans hP.symm)

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.one_row_image
#print axioms Sl3Rank.AltThree.PlaneGeometry.plane_unique
