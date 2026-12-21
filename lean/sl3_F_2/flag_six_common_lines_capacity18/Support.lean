import sl3_F_2.flag_six_common_lines_capacity18.ProjectionGuards

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS counterRows
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem TableSpec.ext {tables : List (List PointRow)} {s s' : St}
    (h : TableSpec D ch tables s) (he : Ext s s') : TableSpec D ch tables s' :=
  fun m => ModeSpec.ext D ch (h m) he

def SupportSpec (lines marks : ℕ → ℕ → ℕ → ℕ → Bool) (i m k : ℕ)
    (q : List (List ℤ) × List ℤ) (s : St) : Prop :=
  GuardsReady ENV s q.1 ∧ List.Forall₂ (Holds ENV s) q.2
    ((List.range 18).map fun t => aBit D m (FlagLive14Capacity.flagAt i) t && marks i m k t)

theorem SupportSpec.ext {lines marks : ℕ → ℕ → ℕ → ℕ → Bool} {i m k : ℕ}
    {q : List (List ℤ) × List ℤ} {s s' : St} (h : SupportSpec D ch lines marks i m k q s)
    (he : Ext s s') : SupportSpec D ch lines marks i m k q s' :=
  ⟨h.1.ext he,Forall₂_ext h.2 he⟩

theorem supportCircuit_spec (lines marks : ℕ → ℕ → ℕ → ℕ → Bool) (hw : WitnessSpec D lines marks)
    {s : St} (hs : Inv ENV s) {points : List (List PointRow)} {projections : List (List (List (List ℤ)))}
    (hpoints : TableSpec D ch points s) (hprojections : ProjectionTableSpec D ch projections s)
    (i : ℕ) (hi : i<21) (m : Fin 3) (k : ℕ) (hk : k<2) (ls ms : List (List ℤ))
    (hlines : List.Forall₂ (Holds ENV s) (ls.getD k []) ((List.range 4).map (lines i m k)))
    (hmarks : List.Forall₂ (Holds ENV s) (ms.getD k []) ((List.range 18).map (marks i m k))) :
    Inv ENV (supportCircuit points projections i m.val ls ms k s).2 ∧
      Ext s (supportCircuit points projections i m.val ls ms k s).2 ∧
      SupportSpec D ch lines marks i m.val k (supportCircuit points projections i m.val ls ms k s).1
        (supportCircuit points projections i m.val ls ms k s).2 := by
  let row := ownPoint points m.val i
  let p := FlagLive14Capacity.flagAt i
  let live := mapS (fun pair s => gAND pair.1 pair.2 s) (row.active.zip (ms.getD k [])) s
  have hr := tablePoint_spec D ch hpoints i hi m
  have ha := forall2_holds_map hr.1
  obtain ⟨a1,a2,a3⟩ := andZip_spec hs ha hmarks
  have hab : List.Forall₂ (Holds ENV live.2) live.1
      ((List.range 18).map fun t => aBit D m p t && marks i m k t) := by
    simpa only [zip_same_map,List.map_map,Function.comp_def,aBit,p,FlagLive14Capacity.flagAt,live,row] using a3
  have hlen : live.1.length=18 := by rw [hab.length_eq];simp
  let threshold := counterRows live.1 2 0 live.1 [] live.2
  obtain ⟨b1,b2,b3,b4⟩ := counterRows_spec (k := 2) live.2 hab live.1 0 [] live.2
    (by rfl) (by omega) (Ext.refl _) a1 (by simp) (by intro j hj hj0;omega)
  have hthreshold := b4 2 (by omega) (by rw [hlen];omega)
  have hr' := PointSpec.ext D ch hr (a2.trans b2)
  have hline' := Forall₂_ext hlines (a2.trans b2)
  have hmarks' := Forall₂_ext hmarks (a2.trans b2)
  have hhead : List.Forall₂ (Holds ENV threshold.2) [row.low5,row.high7]
      [decide (rawWeight D m p.x≤5),decide (7≤rawWeight D m p.x)] :=
    .cons hr'.2.1 (.cons hr'.2.2 .nil)
  have gline : GuardsReady ENV threshold.2 [[row.low5,row.high7]++ls.getD k []] := by
    intro c hc
    have hc' : c=[row.low5,row.high7]++ls.getD k [] := by simpa using hc
    subst c
    exact ⟨_,holds_append hhead hline',lineBools_true _ _
      (fun hw' => (hw i hi m m.isLt hw').1 k hk)⟩
  have gprojection := projectionGuards_ready D ch lines marks hw
    (TableSpec.ext D ch hpoints (a2.trans b2)) (ProjectionTableSpec.ext D ch hprojections (a2.trans b2))
    i hi m k hk (ls.getD k []) (ms.getD k []) hline' hmarks'
  have gsupport : GuardsReady ENV threshold.2 [[row.low5,row.high7]++[threshold.1.getD 1 0]] := by
    intro c hc
    have hc' : c=[row.low5,row.high7]++[threshold.1.getD 1 0] := by simpa using hc
    subst c
    exact ⟨_,holds_append hhead (.cons hthreshold .nil),supportBool_true _ _
      (fun hw' => (hw i hi m m.isLt hw').2.2.1 k hk)⟩
  exact ⟨b1,a2.trans b2,guardsReady_append (guardsReady_append gline gprojection) gsupport,Forall₂_ext hab b2⟩

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.supportCircuit_spec
