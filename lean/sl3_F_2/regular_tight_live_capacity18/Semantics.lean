import sl3_F_2.regular_tight_live_capacity18.Circuits

namespace Sl3Rank.Sat.RegularTightLiveCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RegularTightLive
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem guardClause_spec (hD : D.eval=tau) {s : St} {tables : List (List (ℤ × ℤ))}
    (ht : TableSpec D ch tables s) (g : GuardKey) (hg : g∈guardTargets) :
    ∃ bs,List.Forall₂ (Holds ENV s) (guardClause tables g) bs ∧ bs.any id=true := by
  obtain ⟨hm,hp,hb,hbm⟩ := guardTargets_facts g hg
  let m : Fin 3 := ⟨g.mode,hm⟩
  let b : Fin 3 := ⟨g.opposite,hb⟩
  have ho := ht g.mode hm g.record hp
  have hx := ht g.opposite hb g.record hp
  refine ⟨[decide ((recordAt g.record).d+1≤activeCount D g.mode (recordAt g.record)),
    decide ((recordAt g.record).liveLower≤liveCount D g.opposite (recordAt g.record))],
    .cons ho.1 (.cons hx.2 .nil),?_⟩
  exact FlagLive14Capacity.two_decides_true (bits_guard D hD (recordAt g.record) (recordAt_mem hp) m b
    (by intro h;exact hbm (congrArg Fin.val h)))

theorem append_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) : Inv ENV (append s) ∧ Ext s (append s) := by
  let t := tablesCircuit s
  obtain ⟨t1,t2,t3⟩ := tablesCircuit_spec D ch hs h0
  obtain ⟨g1,g2⟩ := TwoEightsCapacity.appendClauses_spec D ch t1
    (guardTargets.map (guardClause t.1)) (by
      intro c hc
      obtain ⟨g,hg,rfl⟩ := List.mem_map.1 hc
      exact guardClause_spec D ch hD t3 g hg)
  exact ⟨g1,t2.trans g2⟩

end Sl3Rank.Sat.RegularTightLiveCapacity
#print axioms Sl3Rank.Sat.RegularTightLiveCapacity.append_spec
