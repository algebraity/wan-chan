import sl3_F_2.sem12_upper8_live12_fresh_capacity18.CNF

namespace Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
open Sem12PointFiveLive12FreshCapacity (semRecords sem_facts liveSlot)
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem lowPoint_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) (x : ℕ) (hx0 : 0<x) (hx : x<256) :
    GateSpec ENV s (lowPoint m.val x s) (decide (rawWeight D m x≤8)) := by
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m.val) x s) (List.range 18) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV)
    (fun t s => evaluation (TC.factorLits shape18 t m.val) x s) s (List.range 18)
    (fun t z s => Holds ENV s z (TC.dotv (P := shape18) D t m.val x))
    (fun _ _ _ _ h he => Holds.ext h he)
    (by
      intro t ht s' he hinv
      exact TC.evaluation_spec (P := shape18) D ch hinv (h0.trans he) (List.mem_range.1 ht)
        m.isLt hx0 (by
          have hd : shape18.dimOf m.val=8 := by fin_cases m <;> rfl
          simpa [hd] using hx)) s (Ext.refl _) hs
  have hbits := forall2_holds_map e3
  have helen : e.1.length=18 := by simpa using Forall₂_length hbits
  let bs := (List.range 18).map fun t => TC.dotv (P := shape18) D t m.val x
  have hcnt : cntT bs=rawWeight D m x := countBits_eq_rawWeight D m x
  let neg := e.1.map Neg.neg
  have hneg := FlagLive14Capacity.holds_neg_map D ch hbits
  have hneglen : neg.length=18 := by simpa [neg] using helen
  let low := counterRows neg 10 0 neg [] e.2
  obtain ⟨l1,l2,l3,l4⟩ := counterRows_spec (k := 10) e.2 hneg neg 0 [] e.2
    (by rfl) (by omega) (Ext.refl _) e1 (by simp) (by intro j hj hk;omega)
  have hsum18 : cntT (bs.map Bool.not)+rawWeight D m x=18 := by
    rw [← hcnt]
    simpa only [bs,List.length_map,List.length_range] using FlagLive14Capacity.cntT_not_add bs
  have iff10 : 10≤cntT (bs.map Bool.not) ↔ rawWeight D m x≤8 := by omega
  have eq10 : decide (10≤cntT (bs.map Bool.not))=decide (rawWeight D m x≤8) := by simp only [iff10]
  exact ⟨l1,e2.trans l2,(l4 10 (by omega) (by rw [hneglen];omega)).of_eq eq10⟩

def RowSpec (m : Fin 3) (p : FlagRec) (r : Row) (s : St) : Prop :=
  Holds ENV s r.low8 (decide (rawWeight D m p.x≤8)) ∧
  Holds ENV s r.liveLow11 (decide (FlagLive14Capacity.liveCount D m p≤11)) ∧
  Holds ENV s r.liveHigh13 (decide (13≤FlagLive14Capacity.liveCount D m p))

theorem pointCircuit_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : Fin 3) (p : FlagRec) (hp : p∈semRecords) :
    Inv ENV (pointCircuit m p s).2 ∧ Ext s (pointCircuit m p s).2 ∧
      RowSpec D ch m p (pointCircuit m p s).1 (pointCircuit m p s).2 := by
  rcases sem_facts p hp with ⟨_,_,hx0,hx,_,_,_⟩
  let u := lowPoint m p.x s
  obtain ⟨u1,u2,u3⟩ := lowPoint_spec D ch hs h0 m p.x hx0 hx
  let l := mapS (fun t s => liveSlot m t p s) (List.range 18) u.2
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV)
    (fun t s => liveSlot m t p s) u.2 (List.range 18)
    (fun t z s => Holds ENV s z (FlagLive14Capacity.liveBit D m p t))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => Sem12PointFiveLive12FreshCapacity.liveSlot_spec D ch hinv
      ((h0.trans u2).trans he) m t m.isLt (List.mem_range.1 ht) p hp) u.2 (Ext.refl _) u1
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
  have eq7 : decide (7≤cntT (bs.map Bool.not))=decide (FlagLive14Capacity.liveCount D m p≤11) := by simp only [iff7]
  have lo11 := (n4 7 (by omega) (by rw [hneglen];omega)).of_eq eq7
  exact ⟨n1,u2.trans (l2.trans (h2.trans n2)),((u3.ext l2).ext h2).ext n2,lo11,hi13.ext n2⟩

end Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity
#print axioms Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity.lowPoint_spec
#print axioms Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity.pointCircuit_spec
