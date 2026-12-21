import sl3_F_2.flag_near5_live16_capacity18.CNF

namespace Sl3Rank.Sat.FlagNearFiveLive16Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem liveSlot_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m t : ℕ) (hm : m<3) (ht : t<18) (p : FlagRec) (hp : p∈flagRecords) :
    GateSpec ENV s (liveSlot m t p s) (FlagLive14Capacity.liveBit D m p t) := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hd : shape18.dimOf m=8 := by cases m <;> rfl
  let q := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows s
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV)
    (fun y s => evaluation (TC.factorLits shape18 t m) y s) s p.rows
    (fun y z s => Holds ENV s z (TC.dotv (P := shape18) D t m y))
    (fun _ _ _ _ h he => h.ext he)
    (fun y hy s' he hinv => TC.evaluation_spec (P := shape18) D ch hinv
      (h0.trans he) ht hm (flagRecords_row_pos p hp y hy)
      (by simpa [hd] using hf.2.2.1 y hy)) s (Ext.refl _) hs
  have hne : q.1≠[] := by
    have hlen := q3.length_eq
    rw [hf.2.1] at hlen
    intro hz;rw [hz] at hlen;simp at hlen
  obtain ⟨l1,l2,l3⟩ := FlagLive14Capacity.orAll_spec D ch q1 (forall2_holds_map q3) hne
  exact ⟨l1,q2.trans l2,l3.of_eq (by simp [FlagLive14Capacity.liveBit,List.any_map])⟩

def RowSpec (m : Fin 3) (p : FlagRec) (r : Row) (s : St) : Prop :=
  Holds ENV s r.low4 (decide (rawWeight D m p.x≤4)) ∧
  Holds ENV s r.high6 (decide (6≤rawWeight D m p.x)) ∧
  Holds ENV s r.live16 (decide (16≤FlagLive14Capacity.liveCount D m p))

theorem RowSpec.ext {m : Fin 3} {p : FlagRec} {r : Row} {s s' : St}
    (h : RowSpec D ch m p r s) (he : Ext s s') : RowSpec D ch m p r s' :=
  ⟨h.1.ext he,h.2.1.ext he,h.2.2.ext he⟩

theorem pointCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    Inv ENV (pointCircuit m p s).2 ∧ Ext s (pointCircuit m p s).2 ∧
      RowSpec D ch m p (pointCircuit m p s).1 (pointCircuit m p s).2 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hx := flag_input_bounds p.x hf.1
  let u := FlagNearFiveUpper10Capacity.pointCircuit m p.x s
  obtain ⟨u1,u2,u3⟩ := FlagNearFiveUpper10Capacity.pointCircuit_spec D ch hs h0 m p.x (by omega) hx.1
  let l := mapS (fun t s => liveSlot m t p s) (List.range 18) u.2
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV) (fun t s => liveSlot m t p s) u.2 (List.range 18)
    (fun t z s => Holds ENV s z (FlagLive14Capacity.liveBit D m p t))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => liveSlot_spec D ch hinv ((h0.trans u2).trans he)
      m t m.isLt (List.mem_range.1 ht) p hp) u.2 (Ext.refl _) u1
  have hbits := forall2_holds_map l3
  have hlen : l.1.length=18 := by simpa using Forall₂_length hbits
  obtain ⟨c1,c2,c3,c4⟩ := counterRows_spec (k := 16) l.2 hbits l.1 0 [] l.2
    (by rfl) (by omega) (Ext.refl _) l1 (by simp) (by intro j hj hk;omega)
  have hc := c4 16 (by omega) (by rw [hlen];omega)
  exact ⟨c1,u2.trans (l2.trans c2),(u3.1.ext l2).ext c2,(u3.2.1.ext l2).ext c2,hc⟩

end Sl3Rank.Sat.FlagNearFiveLive16Capacity
#print axioms Sl3Rank.Sat.FlagNearFiveLive16Capacity.pointCircuit_spec
