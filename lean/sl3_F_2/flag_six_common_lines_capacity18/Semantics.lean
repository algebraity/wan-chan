import sl3_F_2.flag_six_common_lines_capacity18.Blocks

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS forS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem append_spec (lines marks : ℕ → ℕ → ℕ → ℕ → Bool) (hw : WitnessSpec D lines marks)
    {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (hiV : InputValues ENV s.n lines marks) : Inv ENV (append s) ∧ Ext s (append s) := by
  let points := mapS pointMode (List.range 3) s
  obtain ⟨p1,p2,p3⟩ := tables_spec D ch hs h0
  let projections := mapS projectedMode (List.range 3) points.2
  obtain ⟨q1,q2,q3⟩ := projections_spec D ch p1 (h0.trans p2)
  let pairs := (List.range 21).flatMap fun i => (List.range 3).map fun m => (i,m)
  let blocks := mapS (blockCircuit points.1 projections.1 s.n) pairs projections.2
  obtain ⟨b1,b2,b3⟩ := mapS_spec (env := ENV) (blockCircuit points.1 projections.1 s.n)
    projections.2 pairs (fun pair cs s => GuardsReady ENV s cs)
    (fun _ _ _ _ h he => h.ext he)
    (by
      intro pair hpair s' he hinv
      obtain ⟨i,hi,hpair⟩ := List.mem_flatMap.1 hpair
      obtain ⟨m,hm,hpair⟩ := List.mem_map.1 hpair
      cases hpair
      exact blockCircuit_spec D ch lines marks hw hinv
        (TableSpec.ext D ch p3 (q2.trans he)) (ProjectionTableSpec.ext D ch q3 he)
        s.n hiV i (List.mem_range.1 hi) ⟨m,List.mem_range.1 hm⟩)
    projections.2 (Ext.refl _) q1
  have hg : GuardsReady ENV blocks.2 blocks.1.flatten := by
    intro c hc
    obtain ⟨cs,hcs,hc⟩ := List.mem_flatten.1 hc
    obtain ⟨pair,hpair,hready⟩ := forall2_mem_right b3 hcs
    exact hready c hc
  obtain ⟨g1,g2⟩ := guards_spec b1 hg
  exact ⟨g1,p2.trans (q2.trans (b2.trans g2))⟩

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.append_spec
