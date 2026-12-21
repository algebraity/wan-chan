import sl3_F_2.plane65_capacity13_18.Main
import sl3_F_2.fresh_capacity18.Main

namespace Sl3Rank.Sat.Plane13Capacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

abbrev Triple := ℤ × ℤ × ℤ

def evalTriple (m t : ℕ) (p : CommonPlanes.Rec) (s : St) : Triple × St :=
  let a := evaluation (TC.factorLits shape18 t m) p.planeRec.x s
  let b := evaluation (TC.factorLits shape18 t m) p.planeRec.y a.2
  let c := gXOR a.1 b.1 b.2
  ((a.1,b.1,c.1),c.2)

def liveGate (qs : List Triple) (t : ℕ) (s : St) : ℤ × St :=
  let q := qs.getD t (0,0,0)
  let g := gAND (-q.1) (-q.2.1) s
  (-g.1,g.2)

def counterTriple (qs : List Triple) (s : St) : Triple × St :=
  let a := atLeast (qs.map fun q => q.1) 8 s
  let b := atLeast (qs.map fun q => q.2.1) 8 a.2
  let c := atLeast (qs.map fun q => q.2.2) 8 b.2
  ((a.1,b.1,c.1),c.2)

def finishPlane (qs : List Triple) (q : Triple) (s : St) : List ℤ × St :=
  let l := mapS (liveGate qs) (List.range 18) s
  let d := atLeast l.1 13 l.2
  ([q.1,q.2.1,q.2.2,d.1],d.2)

def planeCircuit (target : ℕ × CommonPlanes.Rec) (s : St) : List ℤ × St :=
  let e := mapS (fun t s => evalTriple target.1 t target.2 s) (List.range 18) s
  let c := counterTriple e.1 e.2
  finishPlane e.1 c.1 c.2

attribute [irreducible] counterTriple finishPlane

def append (s : St) : St :=
  let p := mapS planeCircuit FreshCapacity.planeTargets s
  FreshCapacity.appendUnits p.1.flatten p.2

def encode : St := append FreshCapacity.encode

/-- The filtered actual record order is exactly the frozen emitter's sorted
basis list; no arbitrary plane-basis normalization is inserted. -/
theorem plane_keys_checked : FreshCapacity.planeRecords.map (fun p =>
    (p.planeRec.x,p.planeRec.y,p.planeRec.z))=
    [(27,230,253),(29,102,123),(39,89,126),(46,153,183),
      (54,217,239),(57,159,166),(87,173,250),(109,186,215)] := by decide +kernel

variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def TripleSpec (m t : ℕ) (p : CommonPlanes.Rec) (q : Triple) (s : St) : Prop :=
  Holds ENV s q.1 (TC.dotv (P := shape18) D t m p.planeRec.x) ∧
  Holds ENV s q.2.1 (TC.dotv (P := shape18) D t m p.planeRec.y) ∧
  Holds ENV s q.2.2 (TC.dotv (P := shape18) D t m p.planeRec.z)

theorem TripleSpec.ext {m t : ℕ} {p : CommonPlanes.Rec} {q : Triple} {s s' : St}
    (h : TripleSpec D ch m t p q s) (he : Ext s s') : TripleSpec D ch m t p q s' :=
  ⟨h.1.ext he,h.2.1.ext he,h.2.2.ext he⟩

theorem dotv_xor (t : Fin 18) (m : Fin 3) (x y : ℕ) :
    TC.dotv (P := shape18) D t m (x ^^^ y)=
      xor (TC.dotv (P := shape18) D t m x) (TC.dotv (P := shape18) D t m y) := by
  have hb : ∀ u v : F2,decide (u+v=1)=xor (decide (u=1)) (decide (v=1)) := by decide +kernel
  fin_cases m
  · rw [TC.dotv0,TC.dotv0,TC.dotv0,vec_xor,dotProduct_add];exact hb _ _
  · rw [TC.dotv1,TC.dotv1,TC.dotv1,vec_xor,dotProduct_add];exact hb _ _
  · rw [TC.dotv2,TC.dotv2,TC.dotv2,vec_xor,dotProduct_add];exact hb _ _

theorem planeRecord_xor (p : CommonPlanes.Rec) (hp : p∈FreshCapacity.planeRecords) :
    p.planeRec.z=p.planeRec.x ^^^ p.planeRec.y := by
  obtain ⟨hmem,_,_,_,_,_⟩ := FreshCapacity.planeRecord_facts p hp
  have hr := List.all_eq_true.1 CommonPlanes.commonPlanes_ready p hmem
  have hgeom : p.planeRec.geometryOK=true := by
    have hh : (p.planeRec.geometryOK=true ∧ 8≤p.planeRec.bound) ∧
        p.regular.all p.pointOK=true := by
      simpa only [CommonPlanes.Rec.ready,Bool.and_eq_true,decide_eq_true_eq] using hr
    exact hh.1.1
  have hh := of_decide_eq_true hgeom
  obtain ⟨_,_,_,_,_,_,_,_,_,_,_,h⟩ := hh
  exact h

theorem evalTriple_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    {m t : ℕ} (hm : m<3) (ht : t<18) (p : CommonPlanes.Rec)
    (hp : p∈FreshCapacity.planeRecords) :
    Inv ENV (evalTriple m t p s).2 ∧ Ext s (evalTriple m t p s).2 ∧
      TripleSpec D ch m t p (evalTriple m t p s).1 (evalTriple m t p s).2 := by
  obtain ⟨_,_,hx0,hx,hy0,hy⟩ := FreshCapacity.planeRecord_facts p hp
  have hd : shape18.dimOf m=8 := by cases m <;> rfl
  obtain ⟨a1,a2,a3⟩ := TC.evaluation_spec (P := shape18) D ch hs h0 ht hm hx0 (by simpa [hd] using hx)
  obtain ⟨b1,b2,b3⟩ := TC.evaluation_spec (P := shape18) D ch a1 (h0.trans a2) ht hm hy0 (by simpa [hd] using hy)
  obtain ⟨c1,c2,c3⟩ := gXOR_spec b1 (a3.ext b2) b3
  exact ⟨c1,a2.trans (b2.trans c2),(a3.ext b2).ext c2,b3.ext c2,c3.of_eq (by
    rw [planeRecord_xor p hp]
    exact (dotv_xor D ⟨t,ht⟩ ⟨m,hm⟩ _ _).symm)⟩

theorem point_bits_floor (hD : D.eval=tau) (m : Fin 3) (p : CommonPlanes.Rec)
    (hp : p∈FreshCapacity.planeRecords) (d : ℕ) (hd : d∈p.regular) :
    8≤cntT ((List.range 18).map fun t => TC.dotv (P := shape18) D t m d) := by
  obtain ⟨hmem,h65,_,_,_,_⟩ := FreshCapacity.planeRecord_facts p hp
  have hh := p.plane65_weight_eight hmem h65 D hD d hd
  fin_cases m
  · rw [TC.cnt_dotv0];exact hh.1
  · rw [TC.cnt_dotv1];exact hh.2.1
  · rw [TC.cnt_dotv2];exact hh.2.2

theorem live_bits_floor (hD : D.eval=tau) (m : Fin 3) (p : CommonPlanes.Rec)
    (hp : p∈FreshCapacity.planeRecords) : 13≤cntT ((List.range 18).map fun t =>
      TC.dotv (P := shape18) D t m p.planeRec.x || TC.dotv (P := shape18) D t m p.planeRec.y) := by
  obtain ⟨hmem,h65,_,_,_,_⟩ := FreshCapacity.planeRecord_facts p hp
  have hf := p.plane65_live_thirteen hmem h65 D hD
  rw [Plane65.countLive_eq D m ⟨p.planeRec.x,p.planeRec.y,0,[]⟩]
  fin_cases m
  · exact hf.1
  · exact hf.2.1
  · exact hf.2.2

end Sl3Rank.Sat.Plane13Capacity
#print axioms Sl3Rank.Sat.Plane13Capacity.evalTriple_spec
