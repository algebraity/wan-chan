import sl3_F_2.plane13_capacity18.CNF

namespace Sl3Rank.Sat.Plane13Capacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix
set_option maxHeartbeats 1200000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS atLeast evalTriple liveGate
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem triple_rows {m : ℕ} {p : CommonPlanes.Rec} {s : St} {ts : List ℕ} {qs : List Triple}
    (h : List.Forall₂ (fun t q => TripleSpec D ch m t p q s) ts qs) :
    List.Forall₂ (Holds ENV s) (qs.map fun q => q.1)
      (ts.map fun t => TC.dotv (P := shape18) D t m p.planeRec.x) ∧
    List.Forall₂ (Holds ENV s) (qs.map fun q => q.2.1)
      (ts.map fun t => TC.dotv (P := shape18) D t m p.planeRec.y) ∧
    List.Forall₂ (Holds ENV s) (qs.map fun q => q.2.2)
      (ts.map fun t => TC.dotv (P := shape18) D t m p.planeRec.z) := by
  induction h with
  | nil => exact ⟨.nil,.nil,.nil⟩
  | cons h _ ih => exact ⟨.cons h.1 ih.1,.cons h.2.1 ih.2.1,.cons h.2.2 ih.2.2⟩

#print axioms triple_rows

theorem liveGate_spec {s : St} (hs : Inv ENV s) {qs : List Triple} {m t : ℕ}
    {p : CommonPlanes.Rec} (hq : TripleSpec D ch m t p (qs.getD t (0,0,0)) s) :
    GateSpec ENV s (liveGate qs t s)
      (TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y) := by
  unfold liveGate
  dsimp only
  obtain ⟨g1,g2,g3⟩ := gAND_spec hs hq.1.neg hq.2.1.neg
  exact ⟨g1,g2,g3.neg.of_eq ((by decide : ∀ a b : Bool,Bool.not (Bool.and (Bool.not a) (Bool.not b))=Bool.or a b) _ _)⟩

#print axioms liveGate_spec

def TrueTriple (q : Triple) (s : St) : Prop :=
  Holds ENV s q.1 true ∧ Holds ENV s q.2.1 true ∧ Holds ENV s q.2.2 true

theorem counterTriple_spec {s : St} (hs : Inv ENV s) (qs : List Triple)
    (xs ys zs : List Bool)
    (hx : List.Forall₂ (Holds ENV s) (qs.map fun q => q.1) xs)
    (hy : List.Forall₂ (Holds ENV s) (qs.map fun q => q.2.1) ys)
    (hz : List.Forall₂ (Holds ENV s) (qs.map fun q => q.2.2) zs)
    (h8x : 8≤cntT xs) (h8y : 8≤cntT ys) (h8z : 8≤cntT zs) :
    Inv ENV (counterTriple qs s).2 ∧ Ext s (counterTriple qs s).2 ∧
      TrueTriple D ch (counterTriple qs s).1 (counterTriple qs s).2 := by
  unfold counterTriple
  let a := atLeast (qs.map fun q => q.1) 8 s
  let b := atLeast (qs.map fun q => q.2.1) 8 a.2
  let c := atLeast (qs.map fun q => q.2.2) 8 b.2
  obtain ⟨a1,a2,a3⟩ := atLeast_spec hs hx 8
  obtain ⟨b1,b2,b3⟩ := atLeast_spec a1 (Forall₂_ext hy a2) 8
  obtain ⟨c1,c2,c3⟩ := atLeast_spec b1 (Forall₂_ext (Forall₂_ext hz a2) b2) 8
  exact ⟨c1,a2.trans (b2.trans c2),
    ((a3.of_eq (decide_eq_true h8x)).ext b2).ext c2,
    (b3.of_eq (decide_eq_true h8y)).ext c2,c3.of_eq (decide_eq_true h8z)⟩

#print axioms counterTriple_spec

theorem finishPlane_spec {s : St} (hs : Inv ENV s) (qs : List Triple) (q : Triple)
    (m : ℕ) (p : CommonPlanes.Rec)
    (hqs : List.Forall₂ (fun t z => TripleSpec D ch m t p z s) (List.range 18) qs)
    (hq : TrueTriple D ch q s)
    (h13 : 13≤cntT ((List.range 18).map fun t =>
      TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y)) :
    Inv ENV (finishPlane qs q s).2 ∧ Ext s (finishPlane qs q s).2 ∧
      ∀ z∈(finishPlane qs q s).1,Holds ENV (finishPlane qs q s).2 z true := by
  unfold finishPlane
  have hrows := (forall2_range (0,0,0) hqs).2
  let l := mapS (liveGate qs) (List.range 18) s
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV) (liveGate qs) s (List.range 18)
    (fun t z s => Holds ENV s z
      (TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => liveGate_spec D ch hinv ((hrows t (List.mem_range.1 ht)).ext D ch he))
    s (Ext.refl _) hs
  let d := atLeast l.1 13 l.2
  obtain ⟨d1,d2,d3⟩ := atLeast_spec l1 (forall2_holds_map l3) 13
  have hA := hq.1.ext (l2.trans d2)
  have hB := hq.2.1.ext (l2.trans d2)
  have hC := hq.2.2.ext (l2.trans d2)
  have hD' := d3.of_eq (decide_eq_true h13)
  refine ⟨d1,l2.trans d2,?_⟩
  intro z hz
  change z∈[q.1,q.2.1,q.2.2,d.1] at hz
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
  rcases hz with rfl | rfl | rfl | rfl
  · exact hA
  · exact hB
  · exact hC
  · exact hD'

#print axioms finishPlane_spec

theorem planeCircuit_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (target : ℕ × CommonPlanes.Rec)
    (htarget : target∈FreshCapacity.planeTargets) :
    Inv ENV (planeCircuit target s).2 ∧ Ext s (planeCircuit target s).2 ∧
      ∀ z∈(planeCircuit target s).1,Holds ENV (planeCircuit target s).2 z true := by
  obtain ⟨m,hm,hpair⟩ := List.mem_flatMap.1 htarget
  obtain ⟨p,hp,heq⟩ := List.mem_map.1 hpair
  obtain rfl : (m,p)=target := heq
  have hm' := List.mem_range.1 hm
  let e := mapS (fun t s => evalTriple m t p s) (List.range 18) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV) (fun t s => evalTriple m t p s) s (List.range 18)
    (fun t q s => TripleSpec D ch m t p q s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (fun t ht s' he hinv => evalTriple_spec D ch hinv (h0.trans he) hm'
      (List.mem_range.1 ht) p hp) s (Ext.refl _) hs
  obtain ⟨hx,hy,hz⟩ := triple_rows D ch e3
  obtain ⟨hmem,h65,_,_,_,_⟩ := FreshCapacity.planeRecord_facts p hp
  have hpoints := p.full_points hmem h65
  have ha8 := point_bits_floor D hD ⟨m,hm'⟩ p hp p.planeRec.x (by rw [hpoints];simp)
  have hb8 := point_bits_floor D hD ⟨m,hm'⟩ p hp p.planeRec.y (by rw [hpoints];simp)
  have hc8 := point_bits_floor D hD ⟨m,hm'⟩ p hp p.planeRec.z (by rw [hpoints];simp)
  have hd13 := live_bits_floor D hD ⟨m,hm'⟩ p hp
  let c := counterTriple e.1 e.2
  obtain ⟨c1,c2,c3⟩ := counterTriple_spec D ch e1 e.1 _ _ _ hx hy hz ha8 hb8 hc8
  obtain ⟨f1,f2,f3⟩ := finishPlane_spec D ch c1 e.1 c.1 m p
    (e3.imp (fun _ _ h => h.ext D ch c2)) c3 hd13
  exact ⟨f1,e2.trans (c2.trans f2),f3⟩

#print axioms planeCircuit_spec

private theorem forall2_right_property {α β : Type*} {P : β → Prop} {xs : List α} {ys : List β}
    (h : List.Forall₂ (fun _ b => P b) xs ys) : ∀ b∈ys,P b := by
  induction h with
  | nil => simp
  | cons h _ ih => intro b hb;rcases List.mem_cons.1 hb with rfl | hb;exact h;exact ih b hb

theorem append_spec (hD : D.eval=tau) {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) :
    Inv ENV (append s) ∧ Ext s (append s) := by
  let p := mapS planeCircuit FreshCapacity.planeTargets s
  obtain ⟨p1,p2,p3⟩ := mapS_spec (env := ENV) planeCircuit s FreshCapacity.planeTargets
    (fun _ zs s => ∀ z∈zs,Holds ENV s z true)
    (fun _ _ _ _ h he => fun z hz => (h z hz).ext he)
    (fun target ht s' he hinv => planeCircuit_spec D ch hD hinv (h0.trans he) target ht)
    s (Ext.refl _) hs
  have hall := forall2_right_property p3
  obtain ⟨u1,u2⟩ := FreshCapacity.appendUnits_spec D ch p1 p.1.flatten (by
    intro z hz
    obtain ⟨zs,hzs,hz⟩ := List.mem_flatten.1 hz
    exact hall zs hzs z hz)
  exact ⟨u1,p2.trans u2⟩

end Sl3Rank.Sat.Plane13Capacity
#print axioms Sl3Rank.Sat.Plane13Capacity.append_spec
