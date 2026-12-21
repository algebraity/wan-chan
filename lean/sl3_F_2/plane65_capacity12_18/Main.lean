import sl3_F_2.plane65_capacity12_18.Generic
import sl3_F_2.plane65_capacity11_19.Main

namespace Sl3Rank.Sl3.CommonPlanes
open Bits Matrix Sl3Rank.Sat.SharedCounters
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem plane65_nine_checked :
    commonPlanes.all (fun p => !p.plane65 || decide (9≤p.planeRec.bound))=true := by decide +kernel

theorem Rec.planeSix (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true) :
    PlaneSix tau (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  have hr := List.all_eq_true.1 commonPlanes_ready p hp
  have hf := p.full_points hp h65
  have hx : p.planeRec.x∈p.regular := by rw [hf];simp
  have hy : p.planeRec.y∈p.regular := by rw [hf];simp
  have hz : p.planeRec.z∈p.regular := by rw [hf];simp
  obtain ⟨hdx,hxW,hWx⟩ := p.facts hr hx
  obtain ⟨hdy,hyW,hWy⟩ := p.facts hr hy
  obtain ⟨hdz,hzW,hWz⟩ := p.facts hr hz
  have hgeom : p.planeRec.geometryOK=true := by
    have hparts : (p.planeRec.geometryOK=true ∧ 8≤p.planeRec.bound) ∧
        p.regular.all p.pointOK=true := by
      simpa only [Rec.ready,Bool.and_eq_true,decide_eq_true_eq] using hr
    exact hparts.1.1
  have hxor : p.planeRec.z=p.planeRec.x ^^^ p.planeRec.y := by
    have hh := of_decide_eq_true hgeom
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,h⟩ := hh
    exact h
  have hzvec : vec 8 p.planeRec.z=vec 8 p.planeRec.x+vec 8 p.planeRec.y := by rw [hxor,vec_xor]
  rw [hzvec] at hdz hWz
  have hn := List.all_eq_true.1 plane65_nine_checked p hp
  have hn' : 9≤p.planeRec.bound := by
    simpa only [h65,Bool.not_true,Bool.false_or,decide_eq_true_eq] using hn
  exact ⟨tau_isSymm,hWx,hWy,hWz,hdx,hdy,hdz,hn'.trans (p.planeRec.plane_bound hgeom)⟩

/-- All three ordinary factor families are twelve-live on each of the eight
actual plane65 common radical planes in an eighteen-term decomposition. -/
theorem Rec.plane65_live_twelve (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    12≤planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    12≤planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    12≤planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  have C := p.planeSix hp h65
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨C.live_twelve D hD,C.live_twelve D.swap12 hD12,C.live_twelve D.swap23.swap12 hD312⟩

end Sl3Rank.Sl3.CommonPlanes
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_live_twelve
