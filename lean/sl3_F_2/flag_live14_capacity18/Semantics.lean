import sl3_F_2.flag_live14_capacity18.Circuits

namespace Sl3Rank.Sat.FlagLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix MinimalLive
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem two_decides_true {P Q : Prop} [Decidable P] [Decidable Q]
    (h : P∨Q) : [decide P,decide Q].any id=true := by rcases h with h | h <;> simp [h]

theorem mixed_three_true {P : Prop} [Decidable P] {a b : Bool}
    (h : P∨a=true∨b=true) : [decide P,a,b].any id=true := by rcases h with h | h | h <;> simp [h]

theorem highGuard_spec (hD : D.eval=tau) {s : St} {tables : List (List Row)}
    (ht : TableSpec D ch tables s) (g : GuardKey) (hg : g∈guardTargets) :
    ∃ bs,List.Forall₂ (Holds ENV s) (highGuard tables g) bs ∧ bs.any id=true := by
  obtain ⟨hm,hp,hb,hbm⟩ := guardTargets_facts g hg
  let m : Fin 3 := ⟨g.mode,hm⟩
  let b : Fin 3 := ⟨g.opposite,hb⟩
  have ho := ht g.mode hm g.flag hp
  have hx := ht g.opposite hb g.flag hp
  refine ⟨[decide (13≤ inactiveCount D g.mode (flagAt g.flag)),
    decide (14≤liveCount D g.opposite (flagAt g.flag))],
    .cons ho.2.2.2.1 (.cons hx.2.2.2.2 .nil),?_⟩
  exact two_decides_true (high_bits_guard D hD (flagAt g.flag) (flagAt_mem hp) m b
    (by intro h;exact hbm (congrArg Fin.val h)))

theorem tightGuard_spec (hD : D.eval=tau) {s : St} {tables : List (List Row)}
    (ht : TableSpec D ch tables s) (g : GuardKey) (hg : g∈guardTargets) (t : ℕ) (ht18 : t<18) :
    ∃ bs,List.Forall₂ (Holds ENV s) (tightGuard tables g t) bs ∧ bs.any id=true := by
  obtain ⟨hm,hp,hb,hbm⟩ := guardTargets_facts g hg
  let m : Fin 3 := ⟨g.mode,hm⟩
  let b : Fin 3 := ⟨g.opposite,hb⟩
  have ho := ht g.mode hm g.flag hp
  have hx := ht g.opposite hb g.flag hp
  have ha := (forall2_range 0 ho.1).2 t ht18
  have hl := (forall2_range 0 hx.2.1).2 t ht18
  refine ⟨[decide (5≤activeCount D g.mode (flagAt g.flag)),
    activeBit D g.mode (flagAt g.flag) t,liveBit D g.opposite (flagAt g.flag) t],
    .cons ho.2.2.1 (.cons ha (.cons hl .nil)),?_⟩
  exact mixed_three_true (tight_bits_guard D hD (flagAt g.flag) (flagAt_mem hp) m b
    (by intro h;exact hbm (congrArg Fin.val h)) ⟨t,ht18⟩)

theorem append_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) : Inv ENV (append s) ∧ Ext s (append s) := by
  let t := tablesCircuit s
  obtain ⟨t1,t2,t3⟩ := tablesCircuit_spec D ch hs h0
  let h := TwoEightsCapacity.appendClauses (guardTargets.map (highGuard t.1)) t.2
  obtain ⟨h1,h2⟩ := TwoEightsCapacity.appendClauses_spec D ch t1
    (guardTargets.map (highGuard t.1)) (by
      intro c hc
      obtain ⟨g,hg,rfl⟩ := List.mem_map.1 hc
      exact highGuard_spec D ch hD t3 g hg)
  have ht := t3.ext D ch h2
  obtain ⟨f1,f2⟩ := TwoEightsCapacity.appendClauses_spec D ch h1
    (guardTargets.flatMap fun g => (List.range 18).map (tightGuard t.1 g)) (by
      intro c hc
      obtain ⟨g,hg,hc⟩ := List.mem_flatMap.1 hc
      obtain ⟨n,hn,rfl⟩ := List.mem_map.1 hc
      exact tightGuard_spec D ch hD ht g hg n (List.mem_range.1 hn))
  exact ⟨f1,t2.trans (h2.trans f2)⟩

end Sl3Rank.Sat.FlagLive14Capacity
#print axioms Sl3Rank.Sat.FlagLive14Capacity.append_spec
