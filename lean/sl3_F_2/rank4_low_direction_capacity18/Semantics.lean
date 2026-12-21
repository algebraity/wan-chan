import sl3_F_2.rank4_low_direction_capacity18.Counters
import sl3_F_2.rank4_low_direction18.Main

namespace Sl3Rank.Sat.Rank4LowDirectionCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 200000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS inactiveCircuit modeCircuit toCNF AffineCap12.encode TriangleFreeLifts.encode
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def RowSpec (m : Fin 3) (row : List ℤ) (s : St) : Prop :=
  List.Forall₂ (fun y z => Holds ENV s z (decide (rawWeight D m y≤6))) rank4 row

theorem RowSpec.ext {m : Fin 3} {row : List ℤ} {s s' : St} (h : RowSpec D ch m row s)
    (he : Ext s s') : RowSpec D ch m row s' := h.imp fun _ _ h => Holds.ext h he

theorem rank4_bounds (y : ℕ) (hy : y∈rank4) : 0<y ∧ y<256 := by
  have h : rank4.all (fun y => decide (0<y ∧ y<256))=true := by rfl
  exact of_decide_eq_true (List.all_eq_true.1 h y hy)


theorem mapS_length {α β : Type} (f : α → St → β × St) (l : List α) (s : St) :
    (mapS f l s).1.length=l.length := by
  induction l generalizing s with
  | nil => rfl
  | cons a l ih => simp only [mapS,List.length_cons,ih]


theorem modeCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) : Inv ENV (modeCircuit m.val s).2 ∧ Ext s (modeCircuit m.val s).2 ∧
      RowSpec D ch m (modeCircuit m.val s).1 (modeCircuit m.val s).2 := by
  unfold modeCircuit
  exact mapS_spec (env := ENV) (inactiveCircuit m.val) s rank4
    (fun y z s => Holds ENV s z (decide (rawWeight D m y≤6)))
    (fun _ _ _ _ h he => Holds.ext h he)
    (by
      intro y hy s' he hinv
      obtain ⟨hy0,hy256⟩ := rank4_bounds y hy
      exact inactiveCircuit_spec D ch hinv (h0.trans he) m y hy0 hy256)
    s (Ext.refl _) hs


def TableSpec (tables : List (List ℤ)) (s : St) : Prop :=
  ∀ m : Fin 3,RowSpec D ch m (tables.getD m.val []) s

theorem tables_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) :
    let t := mapS modeCircuit (List.range 3) s
    Inv ENV t.2 ∧ Ext s t.2 ∧ TableSpec D ch t.1 t.2 := by
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := ENV) modeCircuit s (List.range 3)
    (fun m row s => ∀ hm : m<3,RowSpec D ch ⟨m,hm⟩ row s)
    (fun _ _ _ _ h he hm => RowSpec.ext D ch (h hm) he)
    (by
      intro m hm s' he hinv
      obtain ⟨a1,a2,a3⟩ := modeCircuit_spec D ch hinv (h0.trans he) ⟨m,List.mem_range.1 hm⟩
      exact ⟨a1,a2,fun _ => a3⟩)
    s (Ext.refl _) hs
  refine ⟨h1,h2,?_⟩
  intro m
  exact (forall2_range [] h3).2 m.val m.isLt m.isLt


theorem append_spec (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat)
    (hLower : 18≤tau.rank) (hD : D.eval=tau) {s : St}
    (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) : Inv ENV (append s) ∧ Ext s (append s) := by
  let t := mapS modeCircuit (List.range 3) s
  obtain ⟨t1,t2,t3⟩ := tables_spec D ch hs h0
  have htlen : t.1.length=3 := by simpa only [List.length_range] using mapS_length modeCircuit (List.range 3) s
  have hrows : ∀ row∈t.1,∃ bs,List.Forall₂ (Holds ENV t.2) row bs ∧ bs.any id=true := by
    intro row hr
    obtain ⟨i,hi⟩ := List.mem_iff_get.1 hr
    have hi3 : i.val<3 := by simpa only [htlen] using i.isLt
    let m : Fin 3 := ⟨i.val,hi3⟩
    have hrow := t3 m
    have hget : t.1.getD i.val []=row := by
      rw [getD_of_lt t.1 [] i.isLt]
      simpa only [List.get_eq_getElem] using hi
    rw [hget] at hrow
    have hb := forall2_holds_map hrow
    obtain ⟨y,hy,hw⟩ := Rank4LowDirection.every_mode_low hcap hlifts hLower D hD m
    refine ⟨rank4.map (fun y => decide (rawWeight D m y≤6)),hb,?_⟩
    apply List.any_eq_true.2
    exact ⟨true,List.mem_map.2 ⟨y,hy,decide_eq_true hw⟩,rfl⟩
  obtain ⟨g1,g2⟩ := forS_spec (env := ENV) (fun row s => addClause row s) t.2 t.1
    (by
      intro row hr s' he hinv
      obtain ⟨bs,hbs,htrue⟩ := hrows row hr
      exact step_clause hinv (Forall₂_ext hbs he) htrue)
    t.2 (Ext.refl _) t1
  exact ⟨g1,t2.trans g2⟩

end Sl3Rank.Sat.Rank4LowDirectionCapacity
#print axioms Sl3Rank.Sat.Rank4LowDirectionCapacity.append_spec
