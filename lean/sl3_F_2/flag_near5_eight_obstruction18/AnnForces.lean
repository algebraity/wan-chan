import sl3_F_2.flag_near5_eight_obstruction18.AnnPlanes

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits GroupProjection
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

/-- If every annihilator of a proper coordinate subspace has one fixed
orthogonal plane P, that subspace is exactly P and has dimension two. -/
theorem fixed_annihilator_plane (H P : Submodule F2 V3) (hP : Module.finrank F2 P=2)
    (hH : Module.finrank F2 H≤2)
    (hAnn : ∀ r : Fin 7,(∀ w∈H,vec 3 (r.val+1) ⬝ᵥ w=0) → planeSpace r=P) : H=P := by
  have hrank : Module.finrank F2 H=2 := by
    by_contra hn
    have hsmall : Module.finrank F2 H≤1 := by omega
    obtain ⟨a,b,ha,hb,hab,hker⟩ := two_annihilating_rows H hsmall
    let r : Fin 7 := ⟨a.val-1,by omega⟩
    let s : Fin 7 := ⟨b.val-1,by omega⟩
    have hr : r.val+1=a.val := by dsimp [r];omega
    have hs : s.val+1=b.val := by dsimp [s];omega
    have hAr : planeSpace r=P := hAnn r (by
      intro w hw
      rw [hr]
      exact congrFun (hker hw) 0)
    have hAs : planeSpace s=P := hAnn s (by
      intro w hw
      rw [hs]
      exact congrFun (hker hw) 1)
    have he := congrArg (fun k : Fin 7 => k.val+1) (plane_unique r s (hAr.trans hAs.symm))
    rw [hr,hs] at he
    exact hab he
  obtain ⟨a,ha,hker⟩ := one_annihilating_row H hH
  let r : Fin 7 := ⟨a.val-1,by omega⟩
  have hr : r.val+1=a.val := by dsimp [r];omega
  have hAr : planeSpace r=P := hAnn r (by
    intro w hw
    rw [hr]
    exact hker hw)
  have hle : H≤P := by
    rw [← hAr]
    intro w hw
    apply (plane_mem r w).2
    rw [hr]
    exact hker hw
  exact Submodule.eq_of_le_of_finrank_eq hle (hrank.trans hP.symm)

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.fixed_annihilator_plane
