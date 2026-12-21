import sl3_F_2.flag_no5_live14_fresh_capacity18.CNF

namespace Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def RowSpec (m : Fin 3) (p : FlagRec) (r : Row) (s : St) : Prop :=
  Holds ENV s r.low4 (decide (rawWeight D m p.x≤4)) ∧
  Holds ENV s r.high6 (decide (6≤rawWeight D m p.x)) ∧
  Holds ENV s r.live14 (decide (14≤FlagLive14Capacity.liveCount D m p))

theorem pointCircuit_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    Inv ENV (pointCircuit m p s).2 ∧ Ext s (pointCircuit m p s).2 ∧
      RowSpec D ch m p (pointCircuit m p s).1 (pointCircuit m p s).2 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hx := flag_input_bounds p.x hf.1
  let u := FlagNearFiveUpper10Capacity.pointCircuit m p.x s
  obtain ⟨u1,u2,u3⟩ := FlagNearFiveUpper10Capacity.pointCircuit_spec D ch hs h0 m p.x (by omega) hx.1
  let l := mapS (fun t s => FlagNearFiveLive16Capacity.liveSlot m t p s) (List.range 18) u.2
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV)
    (fun t s => FlagNearFiveLive16Capacity.liveSlot m t p s) u.2 (List.range 18)
    (fun t z s => Holds ENV s z (FlagLive14Capacity.liveBit D m p t))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => FlagNearFiveLive16Capacity.liveSlot_spec D ch hinv ((h0.trans u2).trans he)
      m t m.isLt (List.mem_range.1 ht) p hp) u.2 (Ext.refl _) u1
  have hbits := forall2_holds_map l3
  have hlen : l.1.length=18 := by simpa using Forall₂_length hbits
  obtain ⟨c1,c2,c3,c4⟩ := counterRows_spec (k := 14) l.2 hbits l.1 0 [] l.2
    (by rfl) (by omega) (Ext.refl _) l1 (by simp) (by intro j hj hk;omega)
  exact ⟨c1,u2.trans (l2.trans c2),(u3.1.ext l2).ext c2,
    (u3.2.1.ext l2).ext c2,c4 14 (by omega) (by rw [hlen];omega)⟩

theorem actual_live14 (hD : D.eval=tau) (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    14≤FlagLive14Capacity.liveCount D m p := by
  have hx := (p.facts (List.all_eq_true.1 flagRecords_ready p hp)).1
  have hall := FlagNoFive.all_radical_lives_ge_fourteen (by omega) D hD p.x hx
  fin_cases m
  · rw [FlagLive14Capacity.liveCount0,p.live_eq hp];exact hall.1
  · rw [FlagLive14Capacity.liveCount1,p.live_eq hp];exact hall.2.1
  · rw [FlagLive14Capacity.liveCount2,p.live_eq hp];exact hall.2.2

theorem actual_point_ne_five (hD : D.eval=tau) (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    rawWeight D m p.x≠5 := by
  have hx := (p.facts (List.all_eq_true.1 flagRecords_ready p hp)).1
  have hall := FlagNoFive.all_weights_ne_five (by omega) D hD p.x hx
  fin_cases m
  · exact hall.1
  · exact hall.2.1
  · exact hall.2.2

end Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity
#print axioms Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity.pointCircuit_spec
