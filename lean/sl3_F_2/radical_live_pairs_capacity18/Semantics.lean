import sl3_F_2.radical_live_pairs_capacity18.Circuits

namespace Sl3Rank.Sat.RadicalLivePairsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RadicalLivePairs
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem guardClause_spec (hD : D.eval=tau) {s : St} {tables : List (List ℤ)}
    (ht : TableSpec D ch tables s) (g : GuardKey) (hg : g∈guardTargets) :
    ∃ bs,List.Forall₂ (Holds ENV s) (guardClause tables g) bs ∧ bs.any id=true := by
  obtain ⟨hp,hpair⟩ := guardTargets_facts g hg
  have hl3 : g.left<3 := by rcases hpair with ⟨hl,hr⟩ | ⟨hl,hr⟩ | ⟨hl,hr⟩ <;> omega
  have hr3 : g.right<3 := by rcases hpair with ⟨hl,hr⟩ | ⟨hl,hr⟩ | ⟨hl,hr⟩ <;> omega
  have ho := ht g.left hl3 g.record hp
  have hx := ht g.right hr3 g.record hp
  refine ⟨[decide ((recordAt g.record).liveLower≤liveCount D g.left (recordAt g.record)),
    decide ((recordAt g.record).liveLower≤liveCount D g.right (recordAt g.record))],
    .cons ho (.cons hx .nil),?_⟩
  apply FlagLive14Capacity.two_decides_true
  have hh := bits_guards D hD (recordAt g.record) (recordAt_mem hp)
  rcases hpair with ⟨hl,hr⟩ | ⟨hl,hr⟩ | ⟨hl,hr⟩
  · rw [hl,hr];exact hh.1
  · rw [hl,hr];exact hh.2.1
  · rw [hl,hr];exact hh.2.2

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

end Sl3Rank.Sat.RadicalLivePairsCapacity
#print axioms Sl3Rank.Sat.RadicalLivePairsCapacity.append_spec
