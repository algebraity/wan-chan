import sl3_F_2.plane65_capacity18.Geometry
import sl3_F_2.plane65_capacity18.Check0
import sl3_F_2.plane65_capacity18.Check1
import sl3_F_2.plane65_capacity18.Check2
import sl3_F_2.plane65_capacity18.Check3
import sl3_F_2.plane65_capacity18.Check4
import sl3_F_2.plane65_capacity18.Check5
import sl3_F_2.plane65_capacity18.Check6
import sl3_F_2.plane65_capacity18.Check7

namespace Sl3Rank.Sl3
open Finset Matrix Bits
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

theorem capacityPlanes_checked : ∀ p ∈ capacityPlanes, capacityProfileOK p = true := by
  simp only [capacityPlanes,List.forall_mem_cons,List.forall_mem_nil,and_true]
  exact ⟨capacityPlane0_checked,capacityPlane1_checked,capacityPlane2_checked,
    capacityPlane3_checked,capacityPlane4_checked,capacityPlane5_checked,
    capacityPlane6_checked,capacityPlane7_checked,by simp⟩

/-- All eight exceptional planes have live count at least10 in every mode of
an arbitrary exact length18 bracket decomposition. -/
theorem plane65_capacity18_bracket (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hD : D.eval = T) (m : Fin 3) (p : CapacityPlane) (hp : p ∈ capacityPlanes) :
    10 ≤ liveF (famT D m) (vec 8 p.x) (vec 8 p.y) := by
  obtain ⟨hW,h9,h12⟩ := capacityProfile_sound p (capacityPlanes_checked p hp)
    (famT D m) (fun _ _ => rrank_le_live D hD m _ _)
  exact plane_capacity18 (famT D m) _ _ hW h9 h12

/-- The same exact condition on raw covectors of the trace tensor used by
the persistent rank18 solver. -/
theorem plane65_capacity18_tau (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hD : D.eval = tau) (m : Fin 3) (p : CapacityPlane) (hp : p ∈ capacityPlanes) :
    10 ≤ liveF (rawFam D m) (vec 8 p.x) (vec 8 p.y) := by
  let E := D.map (1 : Matrix (Fin 8) (Fin 8) F2)
    (1 : Matrix (Fin 8) (Fin 8) F2) G
  have hE : E.eval = T := by
    rw [Decomp.eval_map, hD, ← T_eq_map]
  have he : famT E m = rawFam D m := by
    funext t
    fin_cases m <;> simp [E, famT, rawFam, Decomp.map, G_mul_G]
  have h := plane65_capacity18_bracket E hE m p hp
  rwa [he] at h

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.plane65_capacity18_tau
