import sl3_F_2.flag_six_common_lines_capacity18.Points

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def ProjectionTermSpec (m t : ℕ) (p : FlagRec) (zs : List ℤ) (s : St) : Prop :=
  List.Forall₂ (fun y z => Holds ENV s z (TC.dotv (P := shape18) D t m y)) p.rows zs

theorem ProjectionTermSpec.ext {m t : ℕ} {p : FlagRec} {zs : List ℤ} {s s' : St}
    (h : ProjectionTermSpec D ch m t p zs s) (he : Ext s s') : ProjectionTermSpec D ch m t p zs s' :=
  h.imp fun _ _ h => h.ext he

theorem projectedTerm_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) (t : ℕ) (ht : t<18) :
    Inv ENV (projectedTerm m.val p t s).2 ∧ Ext s (projectedTerm m.val p t s).2 ∧
      ProjectionTermSpec D ch m.val t p (projectedTerm m.val p t s).1 (projectedTerm m.val p t s).2 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hd : shape18.dimOf m.val=8 := by fin_cases m <;> rfl
  unfold projectedTerm
  exact mapS_spec (env := ENV) _ s p.rows
    (fun y z s => Holds ENV s z (TC.dotv (P := shape18) D t m.val y))
    (fun _ _ _ _ h he => h.ext he)
    (fun y hy s' he hinv => TC.evaluation_spec (P := shape18) D ch hinv (h0.trans he)
      ht m.isLt (flagRecords_row_pos p hp y hy) (by simpa [hd] using hf.2.2.1 y hy))
    s (Ext.refl _) hs

def ProjectionFlagSpec (m : ℕ) (p : FlagRec) (zs : List (List ℤ)) (s : St) : Prop :=
  ∀ t<18,ProjectionTermSpec D ch m t p (zs.getD t []) s

theorem ProjectionFlagSpec.ext {m : ℕ} {p : FlagRec} {zs : List (List ℤ)} {s s' : St}
    (h : ProjectionFlagSpec D ch m p zs s) (he : Ext s s') : ProjectionFlagSpec D ch m p zs s' :=
  fun t ht => ProjectionTermSpec.ext D ch (h t ht) he

theorem projectedFlag_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    Inv ENV (projectedFlag m.val p s).2 ∧ Ext s (projectedFlag m.val p s).2 ∧
      ProjectionFlagSpec D ch m.val p (projectedFlag m.val p s).1 (projectedFlag m.val p s).2 := by
  unfold projectedFlag
  obtain ⟨a,b,c⟩ := mapS_spec (env := ENV) _ s (List.range 18)
    (fun t zs s => ProjectionTermSpec D ch m.val t p zs s)
    (fun _ _ _ _ h he => ProjectionTermSpec.ext D ch h he)
    (fun t ht s' he hinv => projectedTerm_spec D ch hinv (h0.trans he) m p hp t (List.mem_range.1 ht))
    s (Ext.refl _) hs
  exact ⟨a,b,(forall2_range [] c).2⟩

def ProjectionModeSpec (m : ℕ) (zs : List (List (List ℤ))) (s : St) : Prop :=
  List.Forall₂ (fun p zs => ProjectionFlagSpec D ch m p zs s) flagRecords zs

theorem ProjectionModeSpec.ext {m : ℕ} {zs : List (List (List ℤ))} {s s' : St}
    (h : ProjectionModeSpec D ch m zs s) (he : Ext s s') : ProjectionModeSpec D ch m zs s' :=
  h.imp fun _ _ h => ProjectionFlagSpec.ext D ch h he

theorem projectedMode_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) :
    Inv ENV (projectedMode m.val s).2 ∧ Ext s (projectedMode m.val s).2 ∧
      ProjectionModeSpec D ch m.val (projectedMode m.val s).1 (projectedMode m.val s).2 := by
  unfold projectedMode
  exact mapS_spec (env := ENV) _ s flagRecords
    (fun p zs s => ProjectionFlagSpec D ch m.val p zs s)
    (fun _ _ _ _ h he => ProjectionFlagSpec.ext D ch h he)
    (fun p hp s' he hinv => projectedFlag_spec D ch hinv (h0.trans he) m p hp)
    s (Ext.refl _) hs

def ProjectionTableSpec (zs : List (List (List (List ℤ)))) (s : St) : Prop :=
  ∀ m : Fin 3,ProjectionModeSpec D ch m.val (zs.getD m.val []) s

theorem ProjectionTableSpec.ext {zs : List (List (List (List ℤ)))} {s s' : St}
    (h : ProjectionTableSpec D ch zs s) (he : Ext s s') : ProjectionTableSpec D ch zs s' :=
  fun m => ProjectionModeSpec.ext D ch (h m) he

theorem projections_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) :
    let q := mapS projectedMode (List.range 3) s
    Inv ENV q.2 ∧ Ext s q.2 ∧ ProjectionTableSpec D ch q.1 q.2 := by
  obtain ⟨a,b,c⟩ := mapS_spec (env := ENV) projectedMode s (List.range 3)
    (fun m zs s => ∀ hm : m<3,ProjectionModeSpec D ch m zs s)
    (fun _ _ _ _ h he hm => ProjectionModeSpec.ext D ch (h hm) he)
    (by
      intro m hm s' he hinv
      obtain ⟨a,b,c⟩ := projectedMode_spec D ch hinv (h0.trans he) ⟨m,List.mem_range.1 hm⟩
      exact ⟨a,b,fun _ => c⟩)
    s (Ext.refl _) hs
  exact ⟨a,b,fun m => (forall2_range [] c).2 m.val m.isLt m.isLt⟩

theorem tableProjection_spec {tables : List (List (List (List ℤ)))} {s : St}
    (hs : ProjectionTableSpec D ch tables s) (i : ℕ) (hi : i<21) (m : Fin 3)
    (t : ℕ) (ht : t<18) (j : ℕ) (hj : j<4) :
    Holds ENV s (ownProjection tables m.val i t j)
      (TC.dotv (P := shape18) D t m.val ((flagRecords.getD i FlagLive14Capacity.firstFlag).rows.getD j 0)) := by
  have hm := hs m
  have hf : i<flagRecords.length := by rw [flags_length];exact hi
  have hrows : i<(tables.getD m.val []).length := by rw [← hm.length_eq];exact hf
  have hp : ProjectionFlagSpec D ch m.val (flagRecords.getD i FlagLive14Capacity.firstFlag)
      ((tables.getD m.val []).getD i []) s := by
    rw [getD_of_lt flagRecords _ hf,getD_of_lt _ [] hrows]
    simpa only [List.get_eq_getElem] using hm.get hf hrows
  have ht' := hp t ht
  have hlen : (flagRecords.getD i FlagLive14Capacity.firstFlag).rows.length=4 :=
    ((flagRecords.getD i FlagLive14Capacity.firstFlag).facts
      (List.all_eq_true.1 flagRecords_ready _ (flagAt_mem i hi))).2.1
  have hjp : j<(flagRecords.getD i FlagLive14Capacity.firstFlag).rows.length := by omega
  have hjz : j<(((tables.getD m.val []).getD i []).getD t []).length := by rw [← ht'.length_eq];exact hjp
  change Holds ENV s ((((tables.getD m.val []).getD i []).getD t []).getD j 0) _
  rw [getD_of_lt _ 0 hjz,getD_of_lt _ 0 hjp]
  simpa only [List.get_eq_getElem] using ht'.get hjp hjz

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.projections_spec
