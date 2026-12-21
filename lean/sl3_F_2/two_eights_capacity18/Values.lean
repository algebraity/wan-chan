import sl3_F_2.two_eights_capacity18.CNF

namespace Sl3Rank.Sat.TwoEightsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)

def pointBit (p : CommonPlanes.Rec) (i : ℕ) : ℕ :=
  if i=0 then p.planeRec.x else if i=1 then p.planeRec.y else p.planeRec.z

def pointCount (m : ℕ) (p : CommonPlanes.Rec) (i : ℕ) : ℕ :=
  cntT ((List.range 18).map fun t => TC.dotv (P := shape18) D t m (pointBit p i))

def liveCount (m : ℕ) (p : CommonPlanes.Rec) : ℕ :=
  cntT ((List.range 18).map fun t => TC.dotv (P := shape18) D t m p.planeRec.x ||
    TC.dotv (P := shape18) D t m p.planeRec.y)

theorem point_vec (p : CommonPlanes.Rec) (hp : p∈FreshCapacity.planeRecords) (i : Fin 3) :
    vec 8 (pointBit p i)=planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) i := by
  fin_cases i <;> simp [pointBit,planePoint,Plane13Capacity.planeRecord_xor p hp,vec_xor]

theorem pointCount0 (p : CommonPlanes.Rec) (hp : p∈FreshCapacity.planeRecords) (i : Fin 3) :
    pointCount D 0 p i=D.wt1 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) i) := by
  unfold pointCount
  rw [TC.cnt_dotv0,point_vec p hp i]

theorem pointCount1 (p : CommonPlanes.Rec) (hp : p∈FreshCapacity.planeRecords) (i : Fin 3) :
    pointCount D 1 p i=D.wt2 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) i) := by
  unfold pointCount
  rw [TC.cnt_dotv1,point_vec p hp i]

theorem pointCount2 (p : CommonPlanes.Rec) (hp : p∈FreshCapacity.planeRecords) (i : Fin 3) :
    pointCount D 2 p i=D.wt3 (planePoint (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) i) := by
  unfold pointCount
  rw [TC.cnt_dotv2,point_vec p hp i]

theorem liveCount_eq (m : Fin 3) (p : CommonPlanes.Rec) :
    liveCount D m p=if m=0 then planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y)
      else if m=1 then planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y)
      else planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  unfold liveCount
  rw [Plane65.countLive_eq D m ⟨p.planeRec.x,p.planeRec.y,0,[]⟩]
  fin_cases m <;> rfl

theorem liveCount0 (p : CommonPlanes.Rec) :
    liveCount D 0 p=planeLive D.a (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  simpa using liveCount_eq D 0 p

theorem liveCount1 (p : CommonPlanes.Rec) :
    liveCount D 1 p=planeLive D.b (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  simpa using liveCount_eq D 1 p

theorem liveCount2 (p : CommonPlanes.Rec) :
    liveCount D 2 p=planeLive D.c (vec 8 p.planeRec.x) (vec 8 p.planeRec.y) := by
  simpa using liveCount_eq D 2 p

theorem live_bits_guard (hD : D.eval=tau) (p : CommonPlanes.Rec)
    (hp : p∈FreshCapacity.planeRecords) (m b i j : Fin 3) (hbm : b≠m) (hij : i≠j) :
    14≤liveCount D m p ∨ 9≤pointCount D m p i ∨ 9≤pointCount D m p j ∨
      14≤liveCount D b p := by
  obtain ⟨hmem,h65,_,_,_,_⟩ := FreshCapacity.planeRecord_facts p hp
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  have g0 := p.plane65_two_eights_guard_le18 hmem h65 (by omega) D hD i j hij
  have g1 := p.plane65_two_eights_guard_le18 hmem h65 (by omega) D.swap12 hD12 i j hij
  have g2 := p.plane65_two_eights_guard_le18 hmem h65 (by omega) D.swap23.swap12 hD312 i j hij
  fin_cases m
  · fin_cases b
    · exact (hbm rfl).elim
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j]
      rcases g0 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h.1))
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j]
      rcases g0 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h.2.1))
  · fin_cases b
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j]
      rcases g1 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h.1))
    · exact (hbm rfl).elim
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j]
      rcases g1 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h.2.1))
  · fin_cases b
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j]
      rcases g2 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h.1))
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j]
      rcases g2 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h.2.1))
    · exact (hbm rfl).elim

theorem point_bits_guard (hD : D.eval=tau) (p : CommonPlanes.Rec)
    (hp : p∈FreshCapacity.planeRecords) (m b i j k : Fin 3) (hbm : b≠m) (hij : i≠j) :
    14≤liveCount D m p ∨ 9≤pointCount D m p i ∨ 9≤pointCount D m p j ∨
      9≤pointCount D b p k := by
  obtain ⟨hmem,h65,_,_,_,_⟩ := FreshCapacity.planeRecord_facts p hp
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  have g0 := p.plane65_two_eights_guard_le18 hmem h65 (by omega) D hD i j hij
  have g1 := p.plane65_two_eights_guard_le18 hmem h65 (by omega) D.swap12 hD12 i j hij
  have g2 := p.plane65_two_eights_guard_le18 hmem h65 (by omega) D.swap23.swap12 hD312 i j hij
  fin_cases m
  · fin_cases b
    · exact (hbm rfl).elim
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j,pointCount0 D p hp k,pointCount1 D p hp k,pointCount2 D p hp k]
      rcases g0 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (h.2.2.1 k)))
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j,pointCount0 D p hp k,pointCount1 D p hp k,pointCount2 D p hp k]
      rcases g0 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (h.2.2.2 k)))
  · fin_cases b
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j,pointCount0 D p hp k,pointCount1 D p hp k,pointCount2 D p hp k]
      rcases g1 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (h.2.2.1 k)))
    · exact (hbm rfl).elim
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j,pointCount0 D p hp k,pointCount1 D p hp k,pointCount2 D p hp k]
      rcases g1 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (h.2.2.2 k)))
  · fin_cases b
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j,pointCount0 D p hp k,pointCount1 D p hp k,pointCount2 D p hp k]
      rcases g2 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (h.2.2.1 k)))
    · simp only [liveCount0 D,liveCount1 D,liveCount2 D,pointCount0 D p hp i,pointCount0 D p hp j,pointCount1 D p hp i,pointCount1 D p hp j,pointCount2 D p hp i,pointCount2 D p hp j,pointCount0 D p hp k,pointCount1 D p hp k,pointCount2 D p hp k]
      rcases g2 with h | h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (h.2.2.2 k)))
    · exact (hbm rfl).elim

end Sl3Rank.Sat.TwoEightsCapacity
#print axioms Sl3Rank.Sat.TwoEightsCapacity.live_bits_guard
#print axioms Sl3Rank.Sat.TwoEightsCapacity.point_bits_guard
