import sl3_F_2.sem12_upper8_live12_fresh_capacity18.Points
import sl3_F_2.semisimple_minimal12_point_upper8_18.ActualUpperEight

namespace Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive Bits
open Sem12PointFiveLive12FreshCapacity (semRecords sem_facts sem_live_eq)
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS forS pointCircuit modeCircuit
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem actual_scoped_guard (hD : D.eval=tau) (m : Fin 3) (p : FlagRec) (hp : p∈semRecords) :
    rawWeight D m p.x≤8 ∨
      FlagLive14Capacity.liveCount D m p≤11 ∨ 13≤FlagLive14Capacity.liveCount D m p := by
  rcases sem_facts p hp with ⟨hx,hs,_,_,_,_,_⟩
  have hall := Sem12HighPoint.actual_sem_all_modes_live12_own_point_le_eight (by omega) D hD p.x hx hs
  fin_cases m
  · rw [FlagLive14Capacity.liveCount0,sem_live_eq p hp]
    change D.wt1 (vec 8 p.x)≤8 ∨
      subspaceLive D.a (radical tau (vec 8 p.x))≤11 ∨ 13≤subspaceLive D.a (radical tau (vec 8 p.x))
    have hh := hall.1
    omega
  · rw [FlagLive14Capacity.liveCount1,sem_live_eq p hp]
    change D.wt2 (vec 8 p.x)≤8 ∨
      subspaceLive D.b (radical tau (vec 8 p.x))≤11 ∨ 13≤subspaceLive D.b (radical tau (vec 8 p.x))
    have hh := hall.2.1
    omega
  · rw [FlagLive14Capacity.liveCount2,sem_live_eq p hp]
    change D.wt3 (vec 8 p.x)≤8 ∨
      subspaceLive D.c (radical tau (vec 8 p.x))≤11 ∨ 13≤subspaceLive D.c (radical tau (vec 8 p.x))
    have hh := hall.2.2
    omega

def Ready (row : Row) (s : St) : Prop :=
  ∃ bs,List.Forall₂ (Holds ENV s) (guard row) bs ∧ bs.any id=true

theorem Ready.ext {row : Row} {s s' : St} (h : Ready D ch row s) (he : Ext s s') :
    Ready D ch row s' := by
  obtain ⟨bs,hbs,ht⟩ := h
  exact ⟨bs,Forall₂_ext hbs he,ht⟩

theorem row_ready (hD : D.eval=tau) {m : Fin 3} {p : FlagRec} (hp : p∈semRecords)
    {row : Row} {s : St} (h : RowSpec D ch m p row s) : Ready D ch row s := by
  have hh := actual_scoped_guard D hD m p hp
  refine ⟨[decide (rawWeight D m p.x≤8),
           decide (FlagLive14Capacity.liveCount D m p≤11),decide (13≤FlagLive14Capacity.liveCount D m p)],
    .cons h.1 (.cons h.2.1 (.cons h.2.2 .nil)),?_⟩
  simpa using hh

def RowsReady (rows : List Row) (s : St) : Prop := ∀ row∈rows,Ready D ch row s

theorem RowsReady.ext {rows : List Row} {s s' : St}
    (h : RowsReady D ch rows s) (he : Ext s s') : RowsReady D ch rows s' :=
  fun row hr => (h row hr).ext D ch he

theorem modeCircuit_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) :
    Inv ENV (modeCircuit m s).2 ∧ Ext s (modeCircuit m s).2 ∧
      RowsReady D ch (modeCircuit m s).1 (modeCircuit m s).2 := by
  unfold modeCircuit
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) (pointCircuit m.val) s semRecords
    (fun _ row s => Ready D ch row s) (fun _ _ _ _ h he => h.ext D ch he)
    (by
      intro p hp s' he hinv
      obtain ⟨a,b,c⟩ := pointCircuit_spec D ch hinv (h0.trans he) m p hp
      exact ⟨a,b,row_ready D ch hD hp c⟩)
    s (Ext.refl _) hs
  refine ⟨q1,q2,?_⟩
  intro row hr
  obtain ⟨p,hp,h⟩ := forall2_mem_right q3 hr
  exact h

theorem append_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) : Inv ENV (append s) ∧ Ext s (append s) := by
  let q := mapS modeCircuit (List.range 3) s
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) modeCircuit s (List.range 3)
    (fun _ rows s => RowsReady D ch rows s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (by
      intro m hm s' he hinv
      exact modeCircuit_spec D ch hD hinv (h0.trans he) ⟨m,List.mem_range.1 hm⟩)
    s (Ext.refl _) hs
  have hrows : ∀ row∈q.1.flatten,Ready D ch row q.2 := by
    intro row hr
    obtain ⟨rows,hrows,hrow⟩ := List.mem_flatten.1 hr
    obtain ⟨m,hm,hready⟩ := forall2_mem_right q3 hrows
    exact hready row hrow
  obtain ⟨f1,f2⟩ := forS_spec (env := ENV) (fun c s => addClause c s) q.2
    (q.1.flatten.map guard)
    (by
      intro clause hc s' he hinv
      obtain ⟨row,hr,rfl⟩ := List.mem_map.1 hc
      obtain ⟨bs,hbs,htrue⟩ := (hrows row hr).ext D ch he
      exact step_clause hinv hbs htrue)
    q.2 (Ext.refl _) q1
  exact ⟨f1,q2.trans f2⟩

end Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity
#print axioms Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity.actual_scoped_guard
#print axioms Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity.append_spec
