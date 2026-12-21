import sl3_F_2.centralizer_tight_clusters18.Checks

namespace Sl3Rank.Sl3.CommonPlanes
open Bits Matrix Sl3Rank.Sat.SharedCounters
set_option maxHeartbeats 400000
set_option maxRecDepth 100000

theorem common_regular_complete :
    (commonPlanes.flatMap Rec.regular).Perm
      ((List.range' 1 255).filter (fun x => x ∉ rank4)) := by decide +kernel

theorem Rec.three_threshold_pairs (p : Rec) (hp : p.ready = true)
    {r : ℕ} (hr : r ≤ 19) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x y : ℕ) (hx : x ∈ p.regular) (hy : y ∈ p.regular) :
    (7 ≤ D.wt1 (vec 8 x) ∨ 7 ≤ D.wt2 (vec 8 y)) ∧
    (7 ≤ D.wt1 (vec 8 x) ∨ 7 ≤ D.wt3 (vec 8 y)) ∧
    (7 ≤ D.wt2 (vec 8 x) ∨ 7 ≤ D.wt3 (vec 8 y)) := by
  have hD23 : D.swap23.eval = tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  have hD123 : D.swap12.swap23.eval = tau := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  exact ⟨p.threshold_pair hp hr D hD x y hx hy,p.threshold_pair hp hr D.swap23 hD23 x y hx hy,
    p.threshold_pair hp hr D.swap12.swap23 hD123 x y hx hy⟩

theorem all_regular_point_threshold_pairs {r : ℕ} (hr : r ≤ 19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : 0 < x) (hxlt : x < 256) (h4 : x ∉ rank4) :
    (7 ≤ D.wt1 (vec 8 x) ∨ 7 ≤ D.wt2 (vec 8 x)) ∧
    (7 ≤ D.wt1 (vec 8 x) ∨ 7 ≤ D.wt3 (vec 8 x)) ∧
    (7 ≤ D.wt2 (vec 8 x) ∨ 7 ≤ D.wt3 (vec 8 x)) := by
  have hm : x ∈ (commonPlanes.flatMap Rec.regular) := common_regular_complete.mem_iff.mpr (by
    simp only [List.mem_filter,decide_eq_true_eq,List.mem_range'_1]
    exact ⟨⟨by omega,by omega⟩,h4⟩)
  obtain ⟨p,hp,hxp⟩ := List.mem_flatMap.1 hm
  exact p.three_threshold_pairs (List.all_eq_true.1 commonPlanes_ready p hp) hr D hD x x hxp hxp

end Sl3Rank.Sl3.CommonPlanes
#print axioms Sl3Rank.Sl3.CommonPlanes.all_regular_point_threshold_pairs
