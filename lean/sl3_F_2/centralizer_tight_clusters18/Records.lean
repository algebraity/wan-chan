import sl3_F_2.centralizer_tight_clusters18.Basic
import sl3_F_2.centralizer_tight_clusters18.Kernel

namespace Sl3Rank.Sl3.CommonPlanes
open Bits Matrix Sl3Rank.Sat.SharedCounters
set_option maxHeartbeats 400000

structure Rec where
  planeRec : PencilRec
  regular : List ℕ
  plane65 : Bool
  deriving DecidableEq

def Rec.pointOK (p : Rec) (x : ℕ) : Bool :=
  decide (0 < x ∧ x < 256 ∧ x ∉ rank4 ∧ reduce (echelon 8 [p.planeRec.x,p.planeRec.y]) x = 0) &&
    kernel8 x p.planeRec.x && kernel8 x p.planeRec.y

def Rec.ready (p : Rec) : Bool := p.planeRec.geometryOK && decide (8 ≤ p.planeRec.bound) &&
  p.regular.all p.pointOK

theorem Rec.facts (p : Rec) (hp : p.ready = true) {x : ℕ} (hx : x ∈ p.regular) :
    6 ≤ (tau.contract1 (vec 8 x)).rank ∧
      vec 8 x ∈ plane (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ∧
      plane (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) ≤ radical tau (vec 8 x) := by
  have hp' : p.planeRec.geometryOK = true ∧ 8 ≤ p.planeRec.bound ∧
      p.regular.all p.pointOK = true := by
    simpa only [Rec.ready,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using hp
  have hc := List.all_eq_true.1 hp'.2.2 x hx
  have hc' : (0 < x ∧ x < 256 ∧ x ∉ rank4 ∧ reduce (echelon 8 [p.planeRec.x,p.planeRec.y]) x = 0) ∧
      kernel8 x p.planeRec.x = true ∧ kernel8 x p.planeRec.y = true := by
    simpa only [Rec.pointOK,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using hc
  refine ⟨rank_contract_ge_six x hc'.1.2.1 (by omega) hc'.1.2.2.1,?_,
    plane_le_radical_of_kernel8 x _ _ hc'.2.1 hc'.2.2⟩
  have hm := vec_mem_spanL_of_reduce_zero [p.planeRec.x,p.planeRec.y] x hc'.1.2.2.2
  rwa [spanL_pair_eq_plane] at hm

theorem Rec.rank_bound (p : Rec) (hp : p.ready = true) :
    8 ≤ tau.rrank (plane (vec 8 p.planeRec.x) (vec 8 p.planeRec.y)) ⊤ ⊤ := by
  have hp' : p.planeRec.geometryOK = true ∧ 8 ≤ p.planeRec.bound ∧
      p.regular.all p.pointOK = true := by
    simpa only [Rec.ready,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using hp
  exact hp'.2.1.trans (p.planeRec.plane_bound hp'.1)

/-- Different modes may not both be tight6 at ANY two regular directions in
one checked common radical plane, including the same direction. -/
theorem Rec.threshold_pair (p : Rec) (hp : p.ready = true)
    {r : ℕ} (hr : r ≤ 19) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x y : ℕ) (hx : x ∈ p.regular) (hy : y ∈ p.regular) :
    7 ≤ D.wt1 (vec 8 x) ∨ 7 ≤ D.wt2 (vec 8 y) := by
  obtain ⟨hdx,hxW,hWx⟩ := p.facts hp hx
  obtain ⟨hdy,hyW,hWy⟩ := p.facts hp hy
  exact shared_radical_threshold_pair tau_isSymm hr D hD _ (vec 8 x) (vec 8 y)
    hxW hWx hWy 6 6 8 (p.rank_bound hp) (by omega) hdx hdy

end Sl3Rank.Sl3.CommonPlanes
#print axioms Sl3Rank.Sl3.CommonPlanes.Rec.threshold_pair
