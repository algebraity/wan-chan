import sl3_F_2.flag_near5_profile_capacity18.Counters
import sl3_F_2.flag_near5_profile_capacity18.Arithmetic

namespace Sl3Rank.Sat.FlagNearFiveProfileCapacity
open TC SharedCounters Sl3Rank.Sl3 PC
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS pointCircuit modeCircuit toCNF AffineCap12.encode TriangleFreeLifts.encode
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def ModeSpec (m : Fin 3) (rows : List Row) (s : St) : Prop :=
  List.Forall₂ (fun x row => RowSpec D ch m x row s) flagsL rows

theorem ModeSpec.ext {m : Fin 3} {rows : List Row} {s s' : St}
    (h : ModeSpec D ch m rows s) (he : Ext s s') : ModeSpec D ch m rows s' :=
  h.imp fun _ _ h => RowSpec.ext D ch h he

theorem modeCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) : Inv ENV (modeCircuit m.val s).2 ∧ Ext s (modeCircuit m.val s).2 ∧
      ModeSpec D ch m (modeCircuit m.val s).1 (modeCircuit m.val s).2 := by
  unfold modeCircuit
  exact mapS_spec (env := ENV) (pointCircuit m.val) s flagsL
    (fun x row s => RowSpec D ch m x row s)
    (fun _ _ _ _ h he => RowSpec.ext D ch h he)
    (by
      intro x hx s' he hinv
      have hb := flag_input_bounds x hx
      exact pointCircuit_spec D ch hinv (h0.trans he) m x (by omega) hb.1)
    s (Ext.refl _) hs

def TableSpec (tables : List (List Row)) (s : St) : Prop :=
  ∀ m : Fin 3,ModeSpec D ch m (tables.getD m.val []) s

theorem tables_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) :
    let q := mapS modeCircuit (List.range 3) s
    Inv ENV q.2 ∧ Ext s q.2 ∧ TableSpec D ch q.1 q.2 := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := ENV) modeCircuit s (List.range 3)
    (fun m rows s => ∀ hm : m<3,ModeSpec D ch ⟨m,hm⟩ rows s)
    (fun _ _ _ _ h he hm => ModeSpec.ext D ch (h hm) he)
    (by
      intro m hm s' he hinv
      obtain ⟨a1,a2,a3⟩ := modeCircuit_spec D ch hinv (h0.trans he) ⟨m,List.mem_range.1 hm⟩
      exact ⟨a1,a2,fun _ => a3⟩)
    s (Ext.refl _) hs
  exact ⟨h1,h2,fun m => (forall2_range [] h3).2 m.val m.isLt m.isLt⟩

theorem flags_length : flagsL.length=21 := by rfl

theorem flagAt_mem (i : ℕ) (hi : i<21) : flagsL.getD i 0∈flagsL := by
  have hf : i<flagsL.length := by rwa [flags_length]
  rw [getD_of_lt flagsL 0 hf]
  exact List.getElem_mem hf

theorem tablePoint_spec {tables : List (List Row)} {s : St} (hs : TableSpec D ch tables s)
    (i : ℕ) (hi : i<21) (m : Fin 3) :
    RowSpec D ch m (flagsL.getD i 0) (ownRow tables m.val i) s := by
  have hm := hs m
  have hf : i<flagsL.length := by rwa [flags_length]
  have hrows : i<(tables.getD m.val []).length := by rw [← hm.length_eq];exact hf
  change RowSpec D ch m (flagsL.getD i 0) ((tables.getD m.val []).getD i default) s
  rw [getD_of_lt flagsL 0 hf,getD_of_lt (tables.getD m.val []) default hrows]
  simpa only [List.get_eq_getElem] using hm.get hf hrows

theorem guardsAt_holds {tables : List (List Row)} {s : St} (hs : TableSpec D ch tables s)
    (i : ℕ) (hi : i<21) :
    List.Forall₂ (List.Forall₂ (Holds ENV s)) (guardsAt tables i)
      (boolGuards (rawWeight D 0 (flagsL.getD i 0))
        (rawWeight D 1 (flagsL.getD i 0)) (rawWeight D 2 (flagsL.getD i 0))) := by
  have h0 := tablePoint_spec D ch hs i hi 0
  have h1 := tablePoint_spec D ch hs i hi 1
  have h2 := tablePoint_spec D ch hs i hi 2
  exact .cons (.cons h0.1 (.cons h0.2.1 (.cons h1.2.2.1 (.cons h2.2.2.1 .nil))))
    (.cons (.cons h1.1 (.cons h1.2.1 (.cons h0.2.2.1 (.cons h2.2.2.1 .nil))))
    (.cons (.cons h2.1 (.cons h2.2.1 (.cons h0.2.2.1 (.cons h1.2.2.1 .nil))))
    (.cons (.cons h0.1 (.cons h0.2.1 (.cons h1.1 (.cons h1.2.1 (.cons h2.1 (.cons h2.2.1 .nil))))))
    (.cons (.cons h1.1 (.cons h1.2.1 (.cons h2.1 (.cons h2.2.1 (.cons h0.2.2.2 .nil)))))
    (.cons (.cons h0.1 (.cons h0.2.1 (.cons h2.1 (.cons h2.2.1 (.cons h1.2.2.2 .nil)))))
    (.cons (.cons h0.1 (.cons h0.2.1 (.cons h1.1 (.cons h1.2.1 (.cons h2.2.2.2 .nil))))) .nil))))))

theorem guardsAt_sound (hD : D.eval=tau) {tables : List (List Row)} {s : St}
    (hs : TableSpec D ch tables s) (i : ℕ) (hi : i<21) (c : List ℤ) (hc : c∈guardsAt tables i) :
    ∃ bs,List.Forall₂ (Holds ENV s) c bs ∧ bs.any id=true := by
  have hh := guardsAt_holds D ch hs i hi
  obtain ⟨bs,hbs,hholds⟩ := MinimalPairProductsCapacity.forall2_mem_right (List.Forall₂.flip hh) hc
  have hp := FlagFive.all_profiles (by omega) D hD (flagsL.getD i 0) (flagAt_mem i hi)
  change
    (rawWeight D 0 (flagsL.getD i 0)=5 →
      (rawWeight D 1 (flagsL.getD i 0)=5 ∧ rawWeight D 2 (flagsL.getD i 0)≠5 ∧ rawWeight D 2 (flagsL.getD i 0)≤13) ∨
      (rawWeight D 2 (flagsL.getD i 0)=5 ∧ rawWeight D 1 (flagsL.getD i 0)≠5 ∧ rawWeight D 1 (flagsL.getD i 0)≤13)) ∧
    (rawWeight D 1 (flagsL.getD i 0)=5 →
      (rawWeight D 0 (flagsL.getD i 0)=5 ∧ rawWeight D 2 (flagsL.getD i 0)≠5 ∧ rawWeight D 2 (flagsL.getD i 0)≤13) ∨
      (rawWeight D 2 (flagsL.getD i 0)=5 ∧ rawWeight D 0 (flagsL.getD i 0)≠5 ∧ rawWeight D 0 (flagsL.getD i 0)≤13)) ∧
    (rawWeight D 2 (flagsL.getD i 0)=5 →
      (rawWeight D 0 (flagsL.getD i 0)=5 ∧ rawWeight D 1 (flagsL.getD i 0)≠5 ∧ rawWeight D 1 (flagsL.getD i 0)≤13) ∨
      (rawWeight D 1 (flagsL.getD i 0)=5 ∧ rawWeight D 0 (flagsL.getD i 0)≠5 ∧ rawWeight D 0 (flagsL.getD i 0)≤13)) at hp
  exact ⟨bs,hholds,boolGuards_true _ _ _ hp.1 hp.2.1 hp.2.2 bs hbs⟩

theorem append_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) : Inv ENV (append s) ∧ Ext s (append s) := by
  let q := mapS modeCircuit (List.range 3) s
  obtain ⟨q1,q2,q3⟩ := tables_spec D ch hs h0
  obtain ⟨g1,g2⟩ := forS_spec (env := ENV) (fun c s => addClause c s) q.2
    ((List.range 21).flatMap (guardsAt q.1))
    (by
      intro c hc s' he hinv
      obtain ⟨i,hi,hc⟩ := List.mem_flatMap.1 hc
      obtain ⟨bs,hbs,ht⟩ := guardsAt_sound D ch hD q3 i (List.mem_range.1 hi) c hc
      exact step_clause hinv (Forall₂_ext hbs he) ht)
    q.2 (Ext.refl _) q1
  exact ⟨g1,q2.trans g2⟩

end Sl3Rank.Sat.FlagNearFiveProfileCapacity
#print axioms Sl3Rank.Sat.FlagNearFiveProfileCapacity.append_spec
