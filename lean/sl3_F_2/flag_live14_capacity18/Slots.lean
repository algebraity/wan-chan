import sl3_F_2.flag_live14_capacity18.Guards

namespace Sl3Rank.Sat.FlagLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix MinimalLive
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS atLeast
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem orGate_spec {s : St} (hs : Inv ENV s) {a b : ℤ} {u v : Bool}
    (ha : Holds ENV s a u) (hb : Holds ENV s b v) : GateSpec ENV s (orGate a b s) (u||v) := by
  unfold orGate
  obtain ⟨q1,q2,q3⟩ := gAND_spec hs ha.neg hb.neg
  exact ⟨q1,q2,q3.neg.of_eq (by cases u <;> cases v <;> rfl)⟩

theorem orFold_spec {xs : List ℤ} : ∀ {s : St} (_ : Inv ENV s) {a : ℤ} {u : Bool}
    (_ : Holds ENV s a u) {bs : List Bool} (_ : List.Forall₂ (Holds ENV s) xs bs),
    GateSpec ENV s (orFold a xs s) (bs.foldl Bool.or u) := by
  induction xs with
  | nil => intro s hs a u ha bs hx;cases hx;exact ⟨hs,Ext.refl _,ha⟩
  | cons x xs ih =>
    intro s hs a u ha bs hx
    cases hx with
    | cons hx hr =>
      obtain ⟨q1,q2,q3⟩ := orGate_spec D ch hs ha hx
      obtain ⟨f1,f2,f3⟩ := ih q1 q3 (Forall₂_ext hr q2)
      exact ⟨f1,q2.trans f2,f3⟩

theorem or_fold_bool (bs : List Bool) (u : Bool) : bs.foldl Bool.or u=(u||bs.any id) := by
  induction bs generalizing u with
  | nil => simp
  | cons b bs ih => simp [ih,Bool.or_assoc]

theorem orAll_spec {s : St} (hs : Inv ENV s) {xs : List ℤ} {bs : List Bool}
    (h : List.Forall₂ (Holds ENV s) xs bs) (hne : xs≠[]) :
    GateSpec ENV s (orAll xs s) (bs.any id) := by
  cases h with
  | nil => exact (hne rfl).elim
  | cons hx hr =>
    have hh := orFold_spec D ch hs hx hr
    simpa [orAll,or_fold_bool] using hh

def SlotSpec (m t : ℕ) (p : FlagRec) (q : ℤ × ℤ) (s : St) : Prop :=
  Holds ENV s q.1 (activeBit D m p t) ∧ Holds ENV s q.2 (liveBit D m p t)

theorem SlotSpec.ext {m t : ℕ} {p : FlagRec} {q : ℤ × ℤ} {s s' : St}
    (h : SlotSpec D ch m t p q s) (he : Ext s s') : SlotSpec D ch m t p q s' :=
  ⟨h.1.ext he,h.2.ext he⟩

theorem slotCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m t : ℕ) (hm : m<3) (ht : t<18) (p : FlagRec) (hp : p∈flagRecords) :
    Inv ENV (slotCircuit m t p s).2 ∧ Ext s (slotCircuit m t p s).2 ∧
      SlotSpec D ch m t p (slotCircuit m t p s).1 (slotCircuit m t p s).2 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hx := flag_input_bounds p.x hf.1
  have hd : shape18.dimOf m=8 := by cases m <;> rfl
  obtain ⟨a1,a2,a3⟩ := TC.evaluation_spec (P := shape18) D ch hs h0 ht hm (show 0<p.x by omega) (by simpa [hd] using hx.1)
  let b := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows
    (evaluation (TC.factorLits shape18 t m) p.x s).2
  obtain ⟨b1,b2,b3⟩ := mapS_spec (env := ENV)
    (fun y s => evaluation (TC.factorLits shape18 t m) y s)
    (evaluation (TC.factorLits shape18 t m) p.x s).2 p.rows
    (fun y z s => Holds ENV s z (TC.dotv (P := shape18) D t m y))
    (fun _ _ _ _ h he => h.ext he)
    (fun y hy s' he hinv => TC.evaluation_spec (P := shape18) D ch hinv
      ((h0.trans a2).trans he) ht hm (flagRecords_row_pos p hp y hy)
      (by simpa [hd] using hf.2.2.1 y hy))
    (evaluation (TC.factorLits shape18 t m) p.x s).2 (Ext.refl _) a1
  have hne : b.1≠[] := by
    have hlen := b3.length_eq
    rw [hf.2.1] at hlen
    intro hz;rw [hz] at hlen;simp at hlen
  obtain ⟨l1,l2,l3⟩ := orAll_spec D ch b1 (forall2_holds_map b3) hne
  refine ⟨l1,a2.trans (b2.trans l2),(a3.ext b2).ext l2,?_⟩
  exact l3.of_eq (by simp [liveBit,List.any_map])

end Sl3Rank.Sat.FlagLive14Capacity
#print axioms Sl3Rank.Sat.FlagLive14Capacity.slotCircuit_spec
