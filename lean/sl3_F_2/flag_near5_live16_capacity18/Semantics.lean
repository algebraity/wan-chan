import sl3_F_2.flag_near5_live16_capacity18.Points

namespace Sl3Rank.Sat.FlagNearFiveLive16Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS forS pointCircuit modeCircuit
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem actual_live16 (hD : D.eval=tau) (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords)
    (hw : rawWeight D m p.x=5) : 16≤FlagLive14Capacity.liveCount D m p := by
  have hx := (p.facts (List.all_eq_true.1 flagRecords_ready p hp)).1
  fin_cases m
  · rw [FlagLive14Capacity.liveCount0,p.live_eq hp]
    exact FlagStrict.five_own_live_sixteen (by omega) D hD p.x hx hw
  · rw [FlagLive14Capacity.liveCount1,p.live_eq hp]
    have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
    exact FlagStrict.five_own_live_sixteen (by omega) D.swap12 h12 p.x hx hw
  · rw [FlagLive14Capacity.liveCount2,p.live_eq hp]
    have h312 : D.swap23.swap12.eval=tau := by rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
    exact FlagStrict.five_own_live_sixteen (by omega) D.swap23.swap12 h312 p.x hx hw

def GuardReady (row : Row) (s : St) : Prop :=
  ∃ bs,List.Forall₂ (Holds ENV s) (guard row) bs ∧ bs.any id=true

theorem GuardReady.ext {row : Row} {s s' : St} (h : GuardReady D ch row s) (he : Ext s s') :
    GuardReady D ch row s' := by
  obtain ⟨bs,hb,ht⟩ := h
  exact ⟨bs,Forall₂_ext hb he,ht⟩

theorem row_ready (hD : D.eval=tau) {m : Fin 3} {p : FlagRec} (hp : p∈flagRecords)
    {r : Row} {s : St} (h : RowSpec D ch m p r s) : GuardReady D ch r s := by
  refine ⟨[decide (rawWeight D m p.x≤4),decide (6≤rawWeight D m p.x),
    decide (16≤FlagLive14Capacity.liveCount D m p)],.cons h.1 (.cons h.2.1 (.cons h.2.2 .nil)),?_⟩
  have himp := actual_live16 D hD m p hp
  simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq]
  omega

def RowsReady (rows : List Row) (s : St) : Prop := ∀ r∈rows,GuardReady D ch r s

theorem RowsReady.ext {rows : List Row} {s s' : St} (h : RowsReady D ch rows s) (he : Ext s s') :
    RowsReady D ch rows s' := fun r hr => (h r hr).ext D ch he

theorem modeCircuit_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) : Inv ENV (modeCircuit m s).2 ∧ Ext s (modeCircuit m s).2 ∧
      RowsReady D ch (modeCircuit m s).1 (modeCircuit m s).2 := by
  unfold modeCircuit
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) (pointCircuit m.val) s flagRecords
    (fun p row s => GuardReady D ch row s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (by
      intro p hp s' he hinv
      obtain ⟨a,b,c⟩ := pointCircuit_spec D ch hinv (h0.trans he) m p hp
      exact ⟨a,b,row_ready D ch hD hp c⟩)
    s (Ext.refl _) hs
  refine ⟨q1,q2,?_⟩
  intro row hrow
  obtain ⟨p,hp,hh⟩ := forall2_mem_right q3 hrow
  exact hh

theorem append_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) : Inv ENV (append s) ∧ Ext s (append s) := by
  let q := mapS modeCircuit (List.range 3) s
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) modeCircuit s (List.range 3)
    (fun m rows s => RowsReady D ch rows s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (by
      intro m hm s' he hinv
      exact modeCircuit_spec D ch hD hinv (h0.trans he) ⟨m,List.mem_range.1 hm⟩)
    s (Ext.refl _) hs
  obtain ⟨g1,g2⟩ := forS_spec (env := ENV) (fun c s => addClause c s) q.2 (q.1.flatten.map guard)
    (by
      intro c hc s' he hinv
      obtain ⟨row,hrow,rfl⟩ := List.mem_map.1 hc
      obtain ⟨rows,hrows,hrow⟩ := List.mem_flatten.1 hrow
      obtain ⟨m,hm,hready⟩ := forall2_mem_right q3 hrows
      obtain ⟨bs,hholds,htrue⟩ := hready row hrow
      exact step_clause hinv (Forall₂_ext hholds he) htrue)
    q.2 (Ext.refl _) q1
  exact ⟨g1,q2.trans g2⟩

end Sl3Rank.Sat.FlagNearFiveLive16Capacity
#print axioms Sl3Rank.Sat.FlagNearFiveLive16Capacity.append_spec
