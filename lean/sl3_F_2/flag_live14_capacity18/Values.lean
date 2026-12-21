import sl3_F_2.flag_live14_capacity18.CNF

namespace Sl3Rank.Sat.FlagLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix MinimalLive
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)

def activeBit (m : ℕ) (p : FlagRec) (t : ℕ) : Bool := TC.dotv (P := shape18) D t m p.x
def liveBit (m : ℕ) (p : FlagRec) (t : ℕ) : Bool := p.rows.any fun y => TC.dotv (P := shape18) D t m y
def activeCount (m : ℕ) (p : FlagRec) : ℕ := cntT ((List.range 18).map (activeBit D m p))
def inactiveCount (m : ℕ) (p : FlagRec) : ℕ := cntT ((List.range 18).map fun t => !(activeBit D m p t))
def liveCount (m : ℕ) (p : FlagRec) : ℕ := cntT ((List.range 18).map (liveBit D m p))

theorem activeCount0 (p : FlagRec) : activeCount D 0 p=D.wt1 (vec 8 p.x) := TC.cnt_dotv0 (P := shape18) D p.x
theorem activeCount1 (p : FlagRec) : activeCount D 1 p=D.wt2 (vec 8 p.x) := TC.cnt_dotv1 (P := shape18) D p.x
theorem activeCount2 (p : FlagRec) : activeCount D 2 p=D.wt3 (vec 8 p.x) := TC.cnt_dotv2 (P := shape18) D p.x

theorem liveBit0 (p : FlagRec) (t : Fin 18) : liveBit D 0 p t=true ↔ ∃ y∈p.rows,D.a t ⬝ᵥ vec 8 y≠0 := by
  simp [liveBit,TC.dotv0,F2.ne_zero_iff]
theorem liveBit1 (p : FlagRec) (t : Fin 18) : liveBit D 1 p t=true ↔ ∃ y∈p.rows,D.b t ⬝ᵥ vec 8 y≠0 := by
  simp [liveBit,TC.dotv1,F2.ne_zero_iff]
theorem liveBit2 (p : FlagRec) (t : Fin 18) : liveBit D 2 p t=true ↔ ∃ y∈p.rows,D.c t ⬝ᵥ vec 8 y≠0 := by
  simp [liveBit,TC.dotv2,F2.ne_zero_iff]

theorem liveCount0 (p : FlagRec) : liveCount D 0 p=listLive D.a p := by
  unfold liveCount;rw [cntT_map_range];unfold listLive;congr 1;ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,liveBit0]
theorem liveCount1 (p : FlagRec) : liveCount D 1 p=listLive D.b p := by
  unfold liveCount;rw [cntT_map_range];unfold listLive;congr 1;ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,liveBit1]
theorem liveCount2 (p : FlagRec) : liveCount D 2 p=listLive D.c p := by
  unfold liveCount;rw [cntT_map_range];unfold listLive;congr 1;ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,liveBit2]

theorem cntT_not_add (bs : List Bool) : cntT (bs.map Bool.not)+cntT bs=bs.length := by
  induction bs with
  | nil => rfl
  | cons b bs ih => cases b <;> simp [cntT] at * <;> omega

theorem inactive_active_sum (m : ℕ) (p : FlagRec) : inactiveCount D m p+activeCount D m p=18 := by
  have h := cntT_not_add ((List.range 18).map (activeBit D m p))
  simpa [inactiveCount,activeCount,List.map_map,Function.comp_def] using h

end Sl3Rank.Sat.FlagLive14Capacity
