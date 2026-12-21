import sl3_F_2.sem12_point5_live12_fresh_capacity18.CNF

namespace Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem liveSlot_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m t : ℕ) (hm : m<3) (ht : t<18) (p : FlagRec) (hp : p∈semRecords) :
    GateSpec ENV s (liveSlot m t p s) (FlagLive14Capacity.liveBit D m p t) := by
  rcases sem_facts p hp with ⟨_,_,_,_,hlen,hrows,_⟩
  have hd : shape18.dimOf m=8 := by cases m <;> rfl
  let q := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows s
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV)
    (fun y s => evaluation (TC.factorLits shape18 t m) y s) s p.rows
    (fun y z s => Holds ENV s z (TC.dotv (P := shape18) D t m y))
    (fun _ _ _ _ h he => h.ext he)
    (fun y hy s' he hinv => TC.evaluation_spec (P := shape18) D ch hinv
      (h0.trans he) ht hm (hrows y hy).1 (by simpa [hd] using (hrows y hy).2)) s (Ext.refl _) hs
  have hne : q.1≠[] := by
    have hlenq := q3.length_eq
    rw [hlen] at hlenq
    intro hz;rw [hz] at hlenq;simp at hlenq
  obtain ⟨l1,l2,l3⟩ := FlagLive14Capacity.orAll_spec D ch q1 (forall2_holds_map q3) hne
  exact ⟨l1,q2.trans l2,l3.of_eq (by simp [FlagLive14Capacity.liveBit,List.any_map])⟩

def RowSpec (m : Fin 3) (p : FlagRec) (r : Row) (s : St) : Prop :=
  Holds ENV s r.low4 (decide (rawWeight D m p.x≤4)) ∧
  Holds ENV s r.high6 (decide (6≤rawWeight D m p.x)) ∧
  Holds ENV s r.liveLow11 (decide (FlagLive14Capacity.liveCount D m p≤11)) ∧
  Holds ENV s r.liveHigh13 (decide (13≤FlagLive14Capacity.liveCount D m p))

theorem pointCircuit_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) (p : FlagRec) (hp : p∈semRecords) :
    Inv ENV (pointCircuit m p s).2 ∧ Ext s (pointCircuit m p s).2 ∧
      RowSpec D ch m p (pointCircuit m p s).1 (pointCircuit m p s).2 := by
  rcases sem_facts p hp with ⟨_,_,hx0,hx,_,_,_⟩
  let u := FlagNearFiveUpper10Capacity.pointCircuit m p.x s
  obtain ⟨u1,u2,u3⟩ := FlagNearFiveUpper10Capacity.pointCircuit_spec D ch hs h0 m p.x hx0 hx
  let l := mapS (fun t s => liveSlot m t p s) (List.range 18) u.2
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV)
    (fun t s => liveSlot m t p s) u.2 (List.range 18)
    (fun t z s => Holds ENV s z (FlagLive14Capacity.liveBit D m p t))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => liveSlot_spec D ch hinv ((h0.trans u2).trans he)
      m t m.isLt (List.mem_range.1 ht) p hp) u.2 (Ext.refl _) u1
  have hbits := forall2_holds_map l3
  have hlen : l.1.length=18 := by simpa using Forall₂_length hbits
  let high := counterRows l.1 13 0 l.1 [] l.2
  obtain ⟨h1,h2,h3,h4⟩ := counterRows_spec (k := 13) l.2 hbits l.1 0 [] l.2
    (by rfl) (by omega) (Ext.refl _) l1 (by simp) (by intro j hj hk;omega)
  have hi13 := h4 13 (by omega) (by rw [hlen];omega)
  let neg := l.1.map Neg.neg
  have hneg := FlagLive14Capacity.holds_neg_map D ch (Forall₂_ext hbits h2)
  have hneglen : neg.length=18 := by simpa [neg] using hlen
  let low := counterRows neg 7 0 neg [] high.2
  obtain ⟨n1,n2,n3,n4⟩ := counterRows_spec (k := 7) high.2 hneg neg 0 [] high.2
    (by rfl) (by omega) (Ext.refl _) h1 (by simp) (by intro j hj hk;omega)
  let bs := (List.range 18).map (FlagLive14Capacity.liveBit D m p)
  have hsum : cntT (bs.map Bool.not)+FlagLive14Capacity.liveCount D m p=18 := by
    simpa only [bs,FlagLive14Capacity.liveCount,List.length_map,List.length_range] using
      FlagLive14Capacity.cntT_not_add bs
  have iff7 : 7≤cntT (bs.map Bool.not) ↔ FlagLive14Capacity.liveCount D m p≤11 := by omega
  have eq7 : decide (7≤cntT (bs.map Bool.not))=decide (FlagLive14Capacity.liveCount D m p≤11) := by
    simp only [iff7]
  have lo11 := (n4 7 (by omega) (by rw [hneglen];omega)).of_eq eq7
  exact ⟨n1,u2.trans (l2.trans (h2.trans n2)),
    ((u3.1.ext l2).ext h2).ext n2,((u3.2.1.ext l2).ext h2).ext n2,lo11,hi13.ext n2⟩

end Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity
#print axioms Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.liveSlot_spec
#print axioms Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.pointCircuit_spec
