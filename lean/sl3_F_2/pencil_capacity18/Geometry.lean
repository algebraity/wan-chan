import sl3_F_2.pencil_capacity18.Data

namespace Sl3Rank.Sat.SharedCounters
set_option maxRecDepth 100000

def floorAt (x : ℕ) : ℕ := directionFloors.getD x 0
def limitAt (x : ℕ) : ℕ := thresholdLimits.getD x 0
def PencilRec.extra (p : PencilRec) : ℕ := 2*p.bound-floorAt p.x-floorAt p.y-floorAt p.z
def PencilRec.boundsOK (p : PencilRec) : Bool := decide
  (0 < p.extra → floorAt p.x+p.extra ≤ limitAt p.x ∧
    floorAt p.y+p.extra ≤ limitAt p.y ∧ floorAt p.z+p.extra ≤ limitAt p.z)

def PencilRec.ready (p : PencilRec) : Bool := p.geometryOK && p.boundsOK

set_option maxHeartbeats 8000000 in
theorem global_limits_checked : thresholdLimits.length = 256 ∧
    thresholdLimits.all (fun k => decide (k ≤ 18)) = true := by decide +kernel

theorem limitAt_le (x : ℕ) (hx : x < 256) : limitAt x ≤ 18 := by
  have hm : thresholdLimits.getD x 0 ∈ thresholdLimits :=
    Sl3Rank.Sl3.getD_mem_of_lt _ (by rw [global_limits_checked.1];exact hx)
  exact of_decide_eq_true (List.all_eq_true.1 global_limits_checked.2 _ hm)

end Sl3Rank.Sat.SharedCounters
