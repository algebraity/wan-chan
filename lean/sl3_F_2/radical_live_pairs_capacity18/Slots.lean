import sl3_F_2.radical_live_pairs_capacity18.Guards

namespace Sl3Rank.Sat.RadicalLivePairsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RadicalLivePairs
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS atLeast
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def SlotSpec (m t : ℕ) (p : Rec) (q : ℤ) (s : St) : Prop := Holds ENV s q (liveBit D m p t)
theorem SlotSpec.ext {m t : ℕ} {p : Rec} {q : ℤ} {s s' : St}
    (h : SlotSpec D ch m t p q s) (he : Ext s s') : SlotSpec D ch m t p q s' := Holds.ext h he

theorem slotCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m t : ℕ) (hm : m<3) (ht : t<18) (p : Rec) (hp : p∈records) :
    Inv ENV (slotCircuit m t p s).2 ∧ Ext s (slotCircuit m t p s).2 ∧
      SlotSpec D ch m t p (slotCircuit m t p s).1 (slotCircuit m t p s).2 := by
  have hf := p.geometry (p.geometry_ready (List.all_eq_true.1 records_ready p hp))
  have hd : shape18.dimOf m=8 := by cases m <;> rfl
  let b := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows s
  obtain ⟨b1,b2,b3⟩ := mapS_spec (env := ENV)
    (fun y s => evaluation (TC.factorLits shape18 t m) y s) s p.rows
    (fun y z s => Holds ENV s z (TC.dotv (P := shape18) D t m y))
    (fun _ _ _ _ h he => h.ext he)
    (fun y hy s' he hinv => TC.evaluation_spec (P := shape18) D ch hinv
      (h0.trans he) ht hm (hf.2.2.1 y hy).1 (by simpa [hd] using (hf.2.2.1 y hy).2))
    s (Ext.refl _) hs
  have hne : b.1≠[] := by
    have hlen := b3.length_eq
    intro hz
    have hrows : p.rows=[] := List.eq_nil_of_length_eq_zero (by rw [hlen,hz];rfl)
    exact p.rows_nonempty hp hrows
  obtain ⟨l1,l2,l3⟩ := FlagLive14Capacity.orAll_spec D ch b1 (forall2_holds_map b3) hne
  refine ⟨l1,b2.trans l2,?_⟩
  exact l3.of_eq (by simp [liveBit,List.any_map])

end Sl3Rank.Sat.RadicalLivePairsCapacity
#print axioms Sl3Rank.Sat.RadicalLivePairsCapacity.slotCircuit_spec
