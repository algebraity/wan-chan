import sl3_F_2.flag_no5_live14_fresh_capacity18.Points

namespace Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS forS pointCircuit modeCircuit
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def Ready (row : Row) (s : St) : Prop :=
  (∃ bs,List.Forall₂ (Holds ENV s) (pointGuard row) bs ∧ bs.any id=true) ∧
    Holds ENV s row.live14 true

theorem Ready.ext {row : Row} {s s' : St} (h : Ready D ch row s) (he : Ext s s') :
    Ready D ch row s' := by
  obtain ⟨⟨bs,hbs,ht⟩,hl⟩ := h
  exact ⟨⟨bs,Forall₂_ext hbs he,ht⟩,hl.ext he⟩

theorem row_ready (hD : D.eval=tau) {m : Fin 3} {p : FlagRec} (hp : p∈flagRecords)
    {row : Row} {s : St} (h : RowSpec D ch m p row s) : Ready D ch row s := by
  have hn := actual_point_ne_five D hD m p hp
  have hl := actual_live14 D hD m p hp
  refine ⟨⟨[decide (rawWeight D m p.x≤4),decide (6≤rawWeight D m p.x)],
    .cons h.1 (.cons h.2.1 .nil),?_⟩,?_⟩
  · simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq]
    omega
  · simpa only [decide_eq_true hl] using h.2.2

def RowsReady (rows : List Row) (s : St) : Prop := ∀ row∈rows,Ready D ch row s

theorem RowsReady.ext {rows : List Row} {s s' : St}
    (h : RowsReady D ch rows s) (he : Ext s s') : RowsReady D ch rows s' :=
  fun row hr => (h row hr).ext D ch he

theorem modeCircuit_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) :
    Inv ENV (modeCircuit m s).2 ∧ Ext s (modeCircuit m s).2 ∧
      RowsReady D ch (modeCircuit m s).1 (modeCircuit m s).2 := by
  unfold modeCircuit
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) (pointCircuit m.val) s flagRecords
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
    (q.1.flatten.map pointGuard ++ q.1.flatten.map (fun row => [row.live14]))
    (by
      intro clause hc s' he hinv
      rcases List.mem_append.1 hc with hp | hl
      · obtain ⟨row,hr,rfl⟩ := List.mem_map.1 hp
        obtain ⟨bs,hbs,htrue⟩ := ((hrows row hr).ext D ch he).1
        exact step_clause hinv hbs htrue
      · obtain ⟨row,hr,rfl⟩ := List.mem_map.1 hl
        have hh := ((hrows row hr).ext D ch he).2
        exact step_clause hinv (.cons hh .nil) (by simp))
    q.2 (Ext.refl _) q1
  exact ⟨f1,q2.trans f2⟩

end Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity
#print axioms Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity.append_spec
