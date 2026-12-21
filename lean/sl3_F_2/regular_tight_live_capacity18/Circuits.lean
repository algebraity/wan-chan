import sl3_F_2.regular_tight_live_capacity18.Slots

namespace Sl3Rank.Sat.RegularTightLiveCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RegularTightLive
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS atLeast slotCircuit
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def RowSpec (m : ℕ) (p : Rec) (row : ℤ × ℤ) (s : St) : Prop :=
  Holds ENV s row.1 (decide (p.d+1≤activeCount D m p)) ∧
  Holds ENV s row.2 (decide (p.liveLower≤liveCount D m p))

theorem RowSpec.ext {m : ℕ} {p : Rec} {row : ℤ × ℤ} {s s' : St}
    (h : RowSpec D ch m p row s) (he : Ext s s') : RowSpec D ch m p row s' :=
  ⟨h.1.ext he,h.2.ext he⟩

def ModeSpec (m : ℕ) (rows : List (ℤ × ℤ)) (s : St) : Prop :=
  ∀ i<210,RowSpec D ch m (recordAt i) (rows.getD i (0,0)) s
 theorem ModeSpec.ext {m : ℕ} {rows : List (ℤ × ℤ)} {s s' : St}
    (h : ModeSpec D ch m rows s) (he : Ext s s') : ModeSpec D ch m rows s' :=
  fun i hi => (h i hi).ext D ch he
 def TableSpec (tables : List (List (ℤ × ℤ))) (s : St) : Prop :=
  ∀ m<3,ModeSpec D ch m (tables.getD m []) s
 theorem TableSpec.ext {tables : List (List (ℤ × ℤ))} {s s' : St}
    (h : TableSpec D ch tables s) (he : Ext s s') : TableSpec D ch tables s' :=
  fun m hm => (h m hm).ext D ch he

theorem slot_rows {m : ℕ} {p : Rec} {s : St} {ts : List ℕ} {qs : List (ℤ × ℤ)}
    (h : List.Forall₂ (fun t q => SlotSpec D ch m t p q s) ts qs) :
    List.Forall₂ (fun t z => Holds ENV s z (activeBit D m p t)) ts (qs.map Prod.fst) ∧
    List.Forall₂ (fun t z => Holds ENV s z (liveBit D m p t)) ts (qs.map Prod.snd) := by
  induction h with
  | nil => exact ⟨.nil,.nil⟩
  | cons h _ ih => exact ⟨.cons h.1 ih.1,.cons h.2 ih.2⟩

theorem counterRow_spec {s : St} (hs : Inv ENV s) (m : ℕ) (p : Rec) (qs : List (ℤ × ℤ))
    (hqs : List.Forall₂ (fun t q => SlotSpec D ch m t p q s) (List.range 18) qs) :
    Inv ENV (counterRow qs p s).2 ∧ Ext s (counterRow qs p s).2 ∧
      RowSpec D ch m p (counterRow qs p s).1 (counterRow qs p s).2 := by
  unfold counterRow
  obtain ⟨hx,hy⟩ := slot_rows D ch hqs
  obtain ⟨a1,a2,a3⟩ := atLeast_spec hs (forall2_holds_map hx) (p.d+1)
  obtain ⟨b1,b2,b3⟩ := atLeast_spec a1 (Forall₂_ext (forall2_holds_map hy) a2) p.liveLower
  exact ⟨b1,a2.trans b2,a3.ext b2,b3⟩

theorem recordCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : ℕ) (hm : m<3) (p : Rec) (hp : p∈records) :
    Inv ENV (recordCircuit m p s).2 ∧ Ext s (recordCircuit m p s).2 ∧
      RowSpec D ch m p (recordCircuit m p s).1 (recordCircuit m p s).2 := by
  let q := mapS (fun t s => slotCircuit m t p s) (List.range 18) s
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) (fun t s => slotCircuit m t p s)
    s (List.range 18) (fun t q s => SlotSpec D ch m t p q s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (fun t ht s' he hinv => slotCircuit_spec D ch hinv (h0.trans he) m t hm
      (List.mem_range.1 ht) p hp) s (Ext.refl _) hs
  obtain ⟨c1,c2,c3⟩ := counterRow_spec D ch q1 m p q.1 q3
  exact ⟨c1,q2.trans c2,c3⟩

theorem modeCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : ℕ) (hm : m<3) : Inv ENV (modeCircuit m s).2 ∧ Ext s (modeCircuit m s).2 ∧
      ModeSpec D ch m (modeCircuit m s).1 (modeCircuit m s).2 := by
  unfold modeCircuit
  obtain ⟨p1,p2,p3⟩ := mapS_spec (env := ENV) (fun i s => recordCircuit m (recordAt i) s)
    s (List.range 210) (fun i row s => RowSpec D ch m (recordAt i) row s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (fun i hi s' he hinv => recordCircuit_spec D ch hinv (h0.trans he) m hm
      (recordAt i) (recordAt_mem (List.mem_range.1 hi))) s (Ext.refl _) hs
  exact ⟨p1,p2,(forall2_range (0,0) p3).2⟩

theorem tablesCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) :
    Inv ENV (tablesCircuit s).2 ∧ Ext s (tablesCircuit s).2 ∧
      TableSpec D ch (tablesCircuit s).1 (tablesCircuit s).2 := by
  unfold tablesCircuit
  obtain ⟨t1,t2,t3⟩ := mapS_spec (env := ENV) modeCircuit s (List.range 3)
    (fun m rows s => ModeSpec D ch m rows s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (fun m hm s' he hinv => modeCircuit_spec D ch hinv (h0.trans he) m (List.mem_range.1 hm))
    s (Ext.refl _) hs
  exact ⟨t1,t2,(forall2_range [] t3).2⟩

end Sl3Rank.Sat.RegularTightLiveCapacity
#print axioms Sl3Rank.Sat.RegularTightLiveCapacity.tablesCircuit_spec
