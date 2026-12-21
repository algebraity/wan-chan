import sl3_F_2.flag_six_common_lines_capacity18.GuardTools

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem projectionGuards_ready (lines marks : ℕ → ℕ → ℕ → ℕ → Bool)
    (hw : WitnessSpec D lines marks) {s : St} {points : List (List PointRow)}
    {projections : List (List (List (List ℤ)))} (hpoints : TableSpec D ch points s)
    (hprojections : ProjectionTableSpec D ch projections s)
    (i : ℕ) (hi : i<21) (m : Fin 3) (k : ℕ) (hk : k<2)
    (line markers : List ℤ)
    (hlines : List.Forall₂ (Holds ENV s) line ((List.range 4).map (lines i m k)))
    (hmarks : List.Forall₂ (Holds ENV s) markers ((List.range 18).map (marks i m k))) :
    let row := ownPoint points m.val i
    GuardsReady ENV s (projectionGuards projections i ((others m).getD k 0)
      [row.low5,row.high7] row.active line markers) := by
  let row := ownPoint points m.val i
  let p := FlagLive14Capacity.flagAt i
  let w := rawWeight D m p.x
  have hr := tablePoint_spec D ch hpoints i hi m
  have ha := forall2_holds_map hr.1
  change GuardsReady ENV s (projectionGuards projections i ((others m).getD k 0) [row.low5,row.high7] row.active line markers)
  intro c hc
  obtain ⟨t,ht,hc⟩ := List.mem_flatMap.1 hc
  have ht18 := List.mem_range.1 ht
  obtain ⟨j,hj,hc⟩ := List.mem_flatMap.1 hc
  have hj4 := List.mem_range.1 hj
  have hact := map_holds_get ha t ht18
  have hm := map_holds_get hmarks t ht18
  have hl := map_holds_get hlines j hj4
  have hp := tableProjection_spec D ch hprojections i hi
    ⟨_,other_bound m k hk⟩ t ht18 j hj4
  have hlocal : List.Forall₂ (Holds ENV s) ([row.low5,row.high7]++[-(row.active.getD t 0)])
      [decide (w≤5),decide (7≤w),!(aBit D m p t)] :=
    .cons hr.2.1 (.cons hr.2.2 (.cons hact.neg .nil))
  have htr := projectionBools_true w (aBit D m p t) (marks i m k t) (lines i m k j)
    (projBit D ((others m).getD k 0) p t j)
    (fun he hact => (hw i hi m.val m.isLt he).2.1 k hk t ht18 j hj4 hact)
  change c∈[[row.low5,row.high7]++[-(row.active.getD t 0)]++[-(markers.getD t 0),-(line.getD j 0),ownProjection projections ((others m).getD k 0) i t j],
    [row.low5,row.high7]++[-(row.active.getD t 0)]++[markers.getD t 0,-(ownProjection projections ((others m).getD k 0) i t j)],
    [row.low5,row.high7]++[-(row.active.getD t 0)]++[line.getD j 0,-(ownProjection projections ((others m).getD k 0) i t j)]] at hc
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hc
  rcases hc with rfl | rfl | rfl
  · refine ⟨_,holds_append hlocal (.cons hm.neg (.cons hl.neg (.cons hp .nil))),?_⟩
    exact htr _ (by simp [projectionBools,projBit,p,FlagLive14Capacity.flagAt])
  · refine ⟨_,holds_append hlocal (.cons hm (.cons hp.neg .nil)),?_⟩
    exact htr _ (by simp [projectionBools,projBit,p,FlagLive14Capacity.flagAt])
  · refine ⟨_,holds_append hlocal (.cons hl (.cons hp.neg .nil)),?_⟩
    exact htr _ (by simp [projectionBools,projBit,p,FlagLive14Capacity.flagAt])

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.projectionGuards_ready
