import sl3_F_2.flag_six_common_lines_capacity18.Counters

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 PC MinimalLive
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def ModeSpec (m : Fin 3) (rows : List PointRow) (s : St) : Prop :=
  List.Forall₂ (fun x row => PointSpec D ch m x row s) flagRecords rows

theorem ModeSpec.ext {m : Fin 3} {rows : List PointRow} {s s' : St}
    (h : ModeSpec D ch m rows s) (he : Ext s s') : ModeSpec D ch m rows s' :=
  h.imp fun _ _ h => PointSpec.ext D ch h he

theorem pointMode_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) : Inv ENV (pointMode m.val s).2 ∧ Ext s (pointMode m.val s).2 ∧
      ModeSpec D ch m (pointMode m.val s).1 (pointMode m.val s).2 := by
  unfold pointMode
  exact mapS_spec (env := ENV) (pointCircuit m.val) s flagRecords
    (fun x row s => PointSpec D ch m x row s)
    (fun _ _ _ _ h he => PointSpec.ext D ch h he)
    (by
      intro x hx s' he hinv
      exact pointCircuit_spec D ch hinv (h0.trans he) m x hx)
    s (Ext.refl _) hs

def TableSpec (tables : List (List PointRow)) (s : St) : Prop :=
  ∀ m : Fin 3,ModeSpec D ch m (tables.getD m.val []) s

theorem tables_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) :
    let q := mapS pointMode (List.range 3) s
    Inv ENV q.2 ∧ Ext s q.2 ∧ TableSpec D ch q.1 q.2 := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := ENV) pointMode s (List.range 3)
    (fun m rows s => ∀ hm : m<3,ModeSpec D ch ⟨m,hm⟩ rows s)
    (fun _ _ _ _ h he hm => ModeSpec.ext D ch (h hm) he)
    (by
      intro m hm s' he hinv
      obtain ⟨a1,a2,a3⟩ := pointMode_spec D ch hinv (h0.trans he) ⟨m,List.mem_range.1 hm⟩
      exact ⟨a1,a2,fun _ => a3⟩)
    s (Ext.refl _) hs
  exact ⟨h1,h2,fun m => (forall2_range [] h3).2 m.val m.isLt m.isLt⟩

theorem flags_length : flagRecords.length=21 := FlagLive14Capacity.flagRecords_length

theorem flagAt_mem (i : ℕ) (hi : i<21) : flagRecords.getD i FlagLive14Capacity.firstFlag∈flagRecords := by
  have hf : i<flagRecords.length := by rwa [flags_length]
  rw [getD_of_lt flagRecords FlagLive14Capacity.firstFlag hf]
  exact List.getElem_mem hf

theorem tablePoint_spec {tables : List (List PointRow)} {s : St} (hs : TableSpec D ch tables s)
    (i : ℕ) (hi : i<21) (m : Fin 3) :
    PointSpec D ch m (flagRecords.getD i FlagLive14Capacity.firstFlag) (ownPoint tables m.val i) s := by
  have hm := hs m
  have hf : i<flagRecords.length := by rwa [flags_length]
  have hrows : i<(tables.getD m.val []).length := by rw [← hm.length_eq];exact hf
  change PointSpec D ch m (flagRecords.getD i FlagLive14Capacity.firstFlag) ((tables.getD m.val []).getD i default) s
  rw [getD_of_lt flagRecords FlagLive14Capacity.firstFlag hf,getD_of_lt (tables.getD m.val []) default hrows]
  simpa only [List.get_eq_getElem] using hm.get hf hrows


end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.tables_spec
