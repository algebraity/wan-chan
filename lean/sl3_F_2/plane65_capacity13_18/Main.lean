import sl3_F_2.plane65_capacity13_18.Padding
import sl3_F_2.plane65_capacity12_18.Main

namespace Sl3Rank.Sl3.CommonPlanes
open Bits Matrix Sl3Rank.Sat.SharedCounters
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

/-- Actual common radical plane65: each ordinary factor family is thirteen-live. -/
theorem Rec.plane65_live_thirteen (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    13≤planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    13≤planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    13≤planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  have C := p.planeSix hp h65
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨C.live_thirteen D hD,C.live_thirteen D.swap12 hD12,C.live_thirteen D.swap23.swap12 hD312⟩

theorem Rec.regular_is_point (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    (d : ℕ) (hd : d∈p.regular) :
    ∃ i : Fin 3,vec 8 d=planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) i := by
  have hready := List.all_eq_true.1 commonPlanes_ready p hp
  have hgeom : p.planeRec.geometryOK=true := by
    have hparts : (p.planeRec.geometryOK=true ∧ 8≤p.planeRec.bound) ∧
        p.regular.all p.pointOK=true := by
      simpa only [Rec.ready,Bool.and_eq_true,decide_eq_true_eq] using hready
    exact hparts.1.1
  have hxor : p.planeRec.z=p.planeRec.x ^^^ p.planeRec.y := by
    have hh := of_decide_eq_true hgeom
    obtain ⟨_,_,_,_,_,_,_,_,_,_,_,h⟩ := hh
    exact h
  rw [p.full_points hp h65] at hd
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hd
  rcases hd with rfl | rfl | rfl
  · exact ⟨0,rfl⟩
  · exact ⟨1,rfl⟩
  · exact ⟨2,by simp [planePoint,hxor,vec_xor]⟩

/-- All three ordinary families have weight eight at each actual plane65 point. -/
theorem Rec.plane65_weight_eight (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (d : ℕ) (hd : d∈p.regular) :
    8≤D.wt1 (vec 8 d) ∧ 8≤D.wt2 (vec 8 d) ∧ 8≤D.wt3 (vec 8 d) := by
  have C := p.planeSix hp h65
  obtain ⟨i,hi⟩ := p.regular_is_point hp h65 d hd
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  rw [hi]
  exact ⟨C.weight_eight D hD i,C.weight_eight D.swap12 hD12 i,C.weight_eight D.swap23.swap12 hD312 i⟩

/-- Padding by zero summands preserves all live counts, so the ordinary bound
also applies uniformly to decompositions with at most eighteen terms. -/
theorem Rec.plane65_live_thirteen_le18 (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    13≤planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    13≤planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
    13≤planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  have C := p.planeSix hp h65
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨C.live_thirteen_le18 hr D hD,C.live_thirteen_le18 hr D.swap12 hD12,
    C.live_thirteen_le18 hr D.swap23.swap12 hD312⟩

theorem Rec.plane65_weight_eight_le18 (p : Rec) (hp : p∈commonPlanes) (h65 : p.plane65=true)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (d : ℕ) (hd : d∈p.regular) :
    8≤D.wt1 (vec 8 d) ∧ 8≤D.wt2 (vec 8 d) ∧ 8≤D.wt3 (vec 8 d) := by
  have C := p.planeSix hp h65
  obtain ⟨i,hi⟩ := p.regular_is_point hp h65 d hd
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  rw [hi]
  exact ⟨C.weight_eight_le18 hr D hD i,C.weight_eight_le18 hr D.swap12 hD12 i,
    C.weight_eight_le18 hr D.swap23.swap12 hD312 i⟩

end Sl3Rank.Sl3.CommonPlanes
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_live_thirteen
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_weight_eight

#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_live_thirteen_le18
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.plane65_weight_eight_le18
