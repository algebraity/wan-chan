import sl3_F_2.two_eights_capacity18.Values

namespace Sl3Rank.Sat.TwoEightsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS atLeast Plane13Capacity.evalTriple Plane13Capacity.liveGate
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def RowSpec (m : ℕ) (p : CommonPlanes.Rec) (row : List ℤ) (s : St) : Prop :=
  Holds ENV s (row.getD 0 0) (decide (9≤pointCount D m p 0)) ∧
  Holds ENV s (row.getD 1 0) (decide (9≤pointCount D m p 1)) ∧
  Holds ENV s (row.getD 2 0) (decide (9≤pointCount D m p 2)) ∧
  Holds ENV s (row.getD 3 0) (decide (14≤liveCount D m p))

theorem RowSpec.ext {m : ℕ} {p : CommonPlanes.Rec} {row : List ℤ} {s s' : St}
    (h : RowSpec D ch m p row s) (he : Ext s s') : RowSpec D ch m p row s' :=
  ⟨h.1.ext he,h.2.1.ext he,h.2.2.1.ext he,h.2.2.2.ext he⟩

theorem RowSpec.point {m : ℕ} {p : CommonPlanes.Rec} {row : List ℤ} {s : St}
    (h : RowSpec D ch m p row s) (i : Fin 3) :
    Holds ENV s (row.getD i 0) (decide (9≤pointCount D m p i)) := by
  fin_cases i
  · exact h.1
  · exact h.2.1
  · exact h.2.2.1

def ModeSpec (m : ℕ) (rows : List (List ℤ)) (s : St) : Prop :=
  ∀ i<8,RowSpec D ch m (planeAt i) (rows.getD i []) s

theorem ModeSpec.ext {m : ℕ} {rows : List (List ℤ)} {s s' : St}
    (h : ModeSpec D ch m rows s) (he : Ext s s') : ModeSpec D ch m rows s' :=
  fun i hi => (h i hi).ext D ch he

def TableSpec (tables : List (List (List ℤ))) (s : St) : Prop :=
  ∀ m<3,ModeSpec D ch m (tables.getD m []) s

theorem TableSpec.ext {tables : List (List (List ℤ))} {s s' : St}
    (h : TableSpec D ch tables s) (he : Ext s s') : TableSpec D ch tables s' :=
  fun m hm => (h m hm).ext D ch he

def CounterSpec (q : Triple) (s : St) (xs ys zs : List Bool) : Prop :=
  Holds ENV s q.1 (decide (9≤cntT xs)) ∧ Holds ENV s q.2.1 (decide (9≤cntT ys)) ∧
    Holds ENV s q.2.2 (decide (9≤cntT zs))

theorem counterTriple_spec {s : St} (hs : Inv ENV s) (qs : List Triple)
    (xs ys zs : List Bool)
    (hx : List.Forall₂ (Holds ENV s) (qs.map fun q => q.1) xs)
    (hy : List.Forall₂ (Holds ENV s) (qs.map fun q => q.2.1) ys)
    (hz : List.Forall₂ (Holds ENV s) (qs.map fun q => q.2.2) zs) :
    Inv ENV (counterTriple qs s).2 ∧ Ext s (counterTriple qs s).2 ∧
      CounterSpec D ch (counterTriple qs s).1 (counterTriple qs s).2 xs ys zs := by
  unfold counterTriple
  obtain ⟨a1,a2,a3⟩ := atLeast_spec hs hx 9
  obtain ⟨b1,b2,b3⟩ := atLeast_spec a1 (Forall₂_ext hy a2) 9
  obtain ⟨c1,c2,c3⟩ := atLeast_spec b1 (Forall₂_ext (Forall₂_ext hz a2) b2) 9
  exact ⟨c1,a2.trans (b2.trans c2),(a3.ext b2).ext c2,b3.ext c2,c3⟩

theorem finishPlane_spec {s : St} (hs : Inv ENV s) (qs : List Triple) (q : Triple)
    (m : ℕ) (p : CommonPlanes.Rec)
    (hqs : List.Forall₂ (fun t z => Plane13Capacity.TripleSpec D ch m t p z s) (List.range 18) qs)
    (hq : CounterSpec D ch q s
      ((List.range 18).map fun t => TC.dotv (P := shape18) D t m p.planeRec.x)
      ((List.range 18).map fun t => TC.dotv (P := shape18) D t m p.planeRec.y)
      ((List.range 18).map fun t => TC.dotv (P := shape18) D t m p.planeRec.z)) :
    Inv ENV (finishPlane qs q s).2 ∧ Ext s (finishPlane qs q s).2 ∧
      RowSpec D ch m p (finishPlane qs q s).1 (finishPlane qs q s).2 := by
  unfold finishPlane
  have hrows := (forall2_range (0,0,0) hqs).2
  let l := mapS (Plane13Capacity.liveGate qs) (List.range 18) s
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV) (Plane13Capacity.liveGate qs) s (List.range 18)
    (fun t z s => Holds ENV s z
      (TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y))
    (fun _ _ _ _ h he => h.ext he)
    (fun t ht s' he hinv => Plane13Capacity.liveGate_spec D ch hinv
      ((hrows t (List.mem_range.1 ht)).ext D ch he)) s (Ext.refl _) hs
  let d := atLeast l.1 14 l.2
  obtain ⟨d1,d2,d3⟩ := atLeast_spec l1 (forall2_holds_map l3) 14
  have ha := hq.1.ext (l2.trans d2)
  have hb := hq.2.1.ext (l2.trans d2)
  have hc := hq.2.2.ext (l2.trans d2)
  exact ⟨d1,l2.trans d2,ha,hb,hc,d3⟩

theorem planeCircuit_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : ℕ) (hm : m<3) (p : CommonPlanes.Rec)
    (hp : p∈FreshCapacity.planeRecords) :
    Inv ENV (planeCircuit (m,p) s).2 ∧ Ext s (planeCircuit (m,p) s).2 ∧
      RowSpec D ch m p (planeCircuit (m,p) s).1 (planeCircuit (m,p) s).2 := by
  let e := mapS (fun t s => Plane13Capacity.evalTriple m t p s) (List.range 18) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV) (fun t s => Plane13Capacity.evalTriple m t p s)
    s (List.range 18) (fun t q s => Plane13Capacity.TripleSpec D ch m t p q s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (fun t ht s' he hinv => Plane13Capacity.evalTriple_spec D ch hinv (h0.trans he) hm
      (List.mem_range.1 ht) p hp) s (Ext.refl _) hs
  obtain ⟨hx,hy,hz⟩ := Plane13Capacity.triple_rows D ch e3
  let c := counterTriple e.1 e.2
  obtain ⟨c1,c2,c3⟩ := counterTriple_spec D ch e1 e.1 _ _ _ hx hy hz
  obtain ⟨f1,f2,f3⟩ := finishPlane_spec D ch c1 e.1 c.1 m p
    (e3.imp (fun _ _ h => h.ext D ch c2)) c3
  exact ⟨f1,e2.trans (c2.trans f2),f3⟩

theorem modeCircuit_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) (m : ℕ) (hm : m<3) :
    Inv ENV (modeCircuit m s).2 ∧ Ext s (modeCircuit m s).2 ∧
      ModeSpec D ch m (modeCircuit m s).1 (modeCircuit m s).2 := by
  unfold modeCircuit
  obtain ⟨p1,p2,p3⟩ := mapS_spec (env := ENV) (fun i s => planeCircuit (m,planeAt i) s)
    s (List.range 8) (fun i row s => RowSpec D ch m (planeAt i) row s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (fun i hi s' he hinv => planeCircuit_spec D ch hinv (h0.trans he) m hm
      (planeAt i) (planeAt_mem (List.mem_range.1 hi))) s (Ext.refl _) hs
  exact ⟨p1,p2,(forall2_range [] p3).2⟩

theorem tablesCircuit_spec {s : St} (hs : Inv ENV s)
    (h0 : Ext (TC.stInputs shape18) s) :
    Inv ENV (tablesCircuit s).2 ∧ Ext s (tablesCircuit s).2 ∧
      TableSpec D ch (tablesCircuit s).1 (tablesCircuit s).2 := by
  unfold tablesCircuit
  obtain ⟨t1,t2,t3⟩ := mapS_spec (env := ENV) modeCircuit s (List.range 3)
    (fun m rows s => ModeSpec D ch m rows s)
    (fun _ _ _ _ h he => h.ext D ch he)
    (fun m hm s' he hinv => modeCircuit_spec D ch hinv (h0.trans he) m (List.mem_range.1 hm))
    s (Ext.refl _) hs
  exact ⟨t1,t2,(forall2_range [] t3).2⟩

end Sl3Rank.Sat.TwoEightsCapacity
#print axioms Sl3Rank.Sat.TwoEightsCapacity.tablesCircuit_spec
