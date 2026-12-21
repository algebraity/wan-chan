import sl3_F_2.flag_no5_live14_capacity18.CNF

namespace Sl3Rank.Sat.FlagNoFiveLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem liveCircuit_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    Inv ENV (liveCircuit m p s).2 ∧ Ext s (liveCircuit m p s).2 ∧
      Holds ENV (liveCircuit m p s).2 (liveCircuit m p s).1
        (decide (14≤FlagLive14Capacity.liveCount D m p)) := by
  let l := mapS (fun t s => FlagNearFiveLive16Capacity.liveSlot m t p s) (List.range 18) s
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV)
    (fun t s => FlagNearFiveLive16Capacity.liveSlot m t p s) s (List.range 18)
    (fun t z s => Holds ENV s z (FlagLive14Capacity.liveBit D m p t))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => FlagNearFiveLive16Capacity.liveSlot_spec D ch hinv (h0.trans he)
      m t m.isLt (List.mem_range.1 ht) p hp) s (Ext.refl _) hs
  have hbits := forall2_holds_map l3
  have hlen : l.1.length=18 := by simpa using Forall₂_length hbits
  obtain ⟨c1,c2,c3,c4⟩ := counterRows_spec (k := 14) l.2 hbits l.1 0 [] l.2
    (by rfl) (by omega) (Ext.refl _) l1 (by simp) (by intro j hj hk;omega)
  exact ⟨c1,l2.trans c2,c4 14 (by omega) (by rw [hlen];omega)⟩

theorem actual_live14 (hD : D.eval=tau) (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    14≤FlagLive14Capacity.liveCount D m p := by
  have hx := (p.facts (List.all_eq_true.1 flagRecords_ready p hp)).1
  have hall := FlagNoFive.all_radical_lives_ge_fourteen (by omega) D hD p.x hx
  fin_cases m
  · rw [FlagLive14Capacity.liveCount0,p.live_eq hp];exact hall.1
  · rw [FlagLive14Capacity.liveCount1,p.live_eq hp];exact hall.2.1
  · rw [FlagLive14Capacity.liveCount2,p.live_eq hp];exact hall.2.2

def Ready (z : ℤ) (s : St) : Prop := Holds ENV s z true

theorem Ready.ext {z : ℤ} {s s' : St} (h : Ready D ch z s) (he : Ext s s') :
    Ready D ch z s' := Holds.ext h he

def RowsReady (rows : List ℤ) (s : St) : Prop := ∀ z∈rows,Ready D ch z s

theorem RowsReady.ext {rows : List ℤ} {s s' : St}
    (h : RowsReady D ch rows s) (he : Ext s s') : RowsReady D ch rows s' :=
  fun z hz => (h z hz).ext D ch he

theorem modeCircuit_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) :
    Inv ENV (modeCircuit m s).2 ∧ Ext s (modeCircuit m s).2 ∧
      RowsReady D ch (modeCircuit m s).1 (modeCircuit m s).2 := by
  unfold modeCircuit
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) (liveCircuit m.val) s flagRecords
    (fun _ z s => Ready D ch z s) (fun _ _ _ _ h he => h.ext D ch he)
    (by
      intro p hp s' he hinv
      obtain ⟨a,b,c⟩ := liveCircuit_spec D ch hinv (h0.trans he) m p hp
      have hactual := actual_live14 D hD m p hp
      refine ⟨a,b,?_⟩
      simpa only [Ready,decide_eq_true hactual] using c)
    s (Ext.refl _) hs
  refine ⟨q1,q2,?_⟩
  intro z hz
  obtain ⟨p,hp,h⟩ := forall2_mem_right q3 hz
  exact h

end Sl3Rank.Sat.FlagNoFiveLive14Capacity
#print axioms Sl3Rank.Sat.FlagNoFiveLive14Capacity.liveCircuit_spec
#print axioms Sl3Rank.Sat.FlagNoFiveLive14Capacity.actual_live14
