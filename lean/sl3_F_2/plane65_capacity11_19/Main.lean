import sl3_F_2.plane65_capacity11_19.Generic
import sl3_F_2.centralizer_tight_clusters18.Main

namespace Sl3Rank.Sl3.CommonPlanes
open Bits Matrix Sl3Rank.Sat.SharedCounters
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem plane65_full_points_checked :
    commonPlanes.all (fun p => !p.plane65 ||
      decide (p.regular=[p.planeRec.x,p.planeRec.y,p.planeRec.z]))=true := by decide +kernel

theorem Rec.full_points (p : Rec) (hp : p ∈ commonPlanes) (h65 : p.plane65=true) :
    p.regular=[p.planeRec.x,p.planeRec.y,p.planeRec.z] := by
  have h := List.all_eq_true.1 plane65_full_points_checked p hp
  simpa only [h65,Bool.not_true,Bool.false_or,decide_eq_true_eq] using h

/-- Actual common rank6 planes: every family is live on at least11 slots.
This applies to decompositions with zero and repeated factors. -/
theorem Rec.plane65_live_eleven (p : Rec) (hp : p ∈ commonPlanes) (h65 : p.plane65=true)
    {r : ℕ} (hr : r≤19) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    11≤planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    11≤planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    11≤planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  have hready := List.all_eq_true.1 commonPlanes_ready p hp
  have hpts := p.full_points hp h65
  have hx : p.planeRec.x∈p.regular := by rw [hpts];simp
  have hy : p.planeRec.y∈p.regular := by rw [hpts];simp
  have hz : p.planeRec.z∈p.regular := by rw [hpts];simp
  obtain ⟨hdx,hxW,hWx⟩ := p.facts hready hx
  obtain ⟨hdy,hyW,hWy⟩ := p.facts hready hy
  obtain ⟨hdz,hzW,hWz⟩ := p.facts hready hz
  have hgeom : p.planeRec.geometryOK=true := by
    have hparts : (p.planeRec.geometryOK=true ∧ 8≤p.planeRec.bound) ∧
        p.regular.all p.pointOK=true := by
      simpa only [Rec.ready,Bool.and_eq_true,decide_eq_true_eq] using hready
    exact hparts.1.1
  have hxor : p.planeRec.z=p.planeRec.x ^^^ p.planeRec.y := by
    have hf := of_decide_eq_true hgeom
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,h⟩ := hf
    exact h
  have hzvec : vec 8 p.planeRec.z=vec 8 p.planeRec.x+vec 8 p.planeRec.y := by
    rw [hxor,vec_xor]
  rw [hzvec] at hdz hWz
  have hmode : ∀ E : Decomp (Fin 8) (Fin 8) (Fin 8) r, E.eval=tau →
      11≤planeLive E.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
    intro E hE
    exact plane_common_live_ge_eleven tau_isSymm hr E hE _ _ hWx hWy hWz
      hdx hdy hdz (p.rank_bound hready)
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD2312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨hmode D hD,hmode D.swap12 hD12,hmode D.swap23.swap12 hD2312⟩

end Sl3Rank.Sl3.CommonPlanes
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_live_eleven
