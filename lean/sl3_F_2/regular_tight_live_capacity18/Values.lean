import sl3_F_2.regular_tight_live_capacity18.CNF

namespace Sl3Rank.Sat.RegularTightLiveCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RegularTightLive
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)

def activeBit (m : ℕ) (p : Rec) (t : ℕ) : Bool := TC.dotv (P := shape18) D t m p.x
def liveBit (m : ℕ) (p : Rec) (t : ℕ) : Bool := p.rows.any fun y => TC.dotv (P := shape18) D t m y
def activeCount (m : ℕ) (p : Rec) : ℕ := cntT ((List.range 18).map (activeBit D m p))
def liveCount (m : ℕ) (p : Rec) : ℕ := cntT ((List.range 18).map (liveBit D m p))

theorem activeCount0 (p : Rec) : activeCount D 0 p=D.wt1 (vec 8 p.x) := TC.cnt_dotv0 (P := shape18) D p.x
theorem activeCount1 (p : Rec) : activeCount D 1 p=D.wt2 (vec 8 p.x) := TC.cnt_dotv1 (P := shape18) D p.x
theorem activeCount2 (p : Rec) : activeCount D 2 p=D.wt3 (vec 8 p.x) := TC.cnt_dotv2 (P := shape18) D p.x

theorem liveBit0 (p : Rec) (t : Fin 18) : liveBit D 0 p t=true ↔ ∃ y∈p.rows,D.a t ⬝ᵥ vec 8 y≠0 := by
  simp [liveBit,TC.dotv0,F2.ne_zero_iff]
theorem liveBit1 (p : Rec) (t : Fin 18) : liveBit D 1 p t=true ↔ ∃ y∈p.rows,D.b t ⬝ᵥ vec 8 y≠0 := by
  simp [liveBit,TC.dotv1,F2.ne_zero_iff]
theorem liveBit2 (p : Rec) (t : Fin 18) : liveBit D 2 p t=true ↔ ∃ y∈p.rows,D.c t ⬝ᵥ vec 8 y≠0 := by
  simp [liveBit,TC.dotv2,F2.ne_zero_iff]

theorem liveCount0 (p : Rec) : liveCount D 0 p=listLive D.a p := by
  unfold liveCount;rw [cntT_map_range];unfold listLive;congr 1;ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,liveBit0]
theorem liveCount1 (p : Rec) : liveCount D 1 p=listLive D.b p := by
  unfold liveCount;rw [cntT_map_range];unfold listLive;congr 1;ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,liveBit1]
theorem liveCount2 (p : Rec) : liveCount D 2 p=listLive D.c p := by
  unfold liveCount;rw [cntT_map_range];unfold listLive;congr 1;ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,liveBit2]


end Sl3Rank.Sat.RegularTightLiveCapacity
