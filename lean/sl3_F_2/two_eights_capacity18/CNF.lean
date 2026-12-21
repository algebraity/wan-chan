import sl3_F_2.regular_two_eights18.Main
import sl3_F_2.plane13_capacity18.Main

namespace Sl3Rank.Sat.TwoEightsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix
set_option maxHeartbeats 1200000
set_option maxRecDepth 100000

abbrev Triple := Plane13Capacity.Triple

def counterTriple (qs : List Triple) (s : St) : Triple × St :=
  let a := atLeast (qs.map fun q => q.1) 9 s
  let b := atLeast (qs.map fun q => q.2.1) 9 a.2
  let c := atLeast (qs.map fun q => q.2.2) 9 b.2
  ((a.1,b.1,c.1),c.2)

def finishPlane (qs : List Triple) (q : Triple) (s : St) : List ℤ × St :=
  let l := mapS (Plane13Capacity.liveGate qs) (List.range 18) s
  let d := atLeast l.1 14 l.2
  ([q.1,q.2.1,q.2.2,d.1],d.2)

def planeCircuit (target : ℕ × CommonPlanes.Rec) (s : St) : List ℤ × St :=
  let e := mapS (fun t s => Plane13Capacity.evalTriple target.1 t target.2 s) (List.range 18) s
  let c := counterTriple e.1 e.2
  finishPlane e.1 c.1 c.2

attribute [irreducible] counterTriple finishPlane

theorem planeRecords_length : FreshCapacity.planeRecords.length=8 := by decide +kernel

def firstPlane : CommonPlanes.Rec :=
  FreshCapacity.planeRecords[0]'(by rw [planeRecords_length];omega)

def planeAt (i : ℕ) : CommonPlanes.Rec := FreshCapacity.planeRecords.getD i firstPlane

theorem planeAt_mem {i : ℕ} (hi : i<8) : planeAt i∈FreshCapacity.planeRecords := by
  unfold planeAt
  have hlen : i<FreshCapacity.planeRecords.length := by rwa [planeRecords_length]
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hlen]
  exact List.getElem_mem _

def modeCircuit (m : ℕ) (s : St) : List (List ℤ) × St :=
  mapS (fun i s => planeCircuit (m,planeAt i) s) (List.range 8) s

def tablesCircuit (s : St) : List (List (List ℤ)) × St :=
  mapS modeCircuit (List.range 3) s

def tableRow (tables : List (List (List ℤ))) (m i : ℕ) : List ℤ :=
  (tables.getD m []).getD i []

structure GuardKey where
  mode : ℕ
  plane : ℕ
  i : ℕ
  j : ℕ
  opposite : ℕ
deriving DecidableEq

def pointPairs : List (ℕ × ℕ) := [(0,1),(0,2),(1,2)]

def guardTargets : List GuardKey :=
  (List.range 3).flatMap fun m => (List.range 8).flatMap fun p =>
    pointPairs.flatMap fun ij => ((List.range 3).filter (fun b => b≠m)).map fun b =>
      ⟨m,p,ij.1,ij.2,b⟩

def guardPrefix (tables : List (List (List ℤ))) (g : GuardKey) : List ℤ :=
  let own := tableRow tables g.mode g.plane
  [own.getD 3 0,own.getD g.i 0,own.getD g.j 0]

def liveGuard (tables : List (List (List ℤ))) (g : GuardKey) : List ℤ :=
  guardPrefix tables g ++ [(tableRow tables g.opposite g.plane).getD 3 0]

def pointGuard (tables : List (List (List ℤ))) (g : GuardKey) (k : ℕ) : List ℤ :=
  guardPrefix tables g ++ [(tableRow tables g.opposite g.plane).getD k 0]

def appendClauses (cs : List (List ℤ)) (s : St) : St := forS (fun c s => addClause c s) cs s

def append (s : St) : St :=
  let t := tablesCircuit s
  let l := appendClauses (guardTargets.map (liveGuard t.1)) t.2
  appendClauses (guardTargets.flatMap fun g => (List.range 3).map (pointGuard t.1 g)) l

def encode : St := append Plane13Capacity.encode

attribute [irreducible] modeCircuit tablesCircuit

theorem guardTargets_facts (g : GuardKey) (hg : g∈guardTargets) :
    g.mode<3 ∧ g.plane<8 ∧ g.i<3 ∧ g.j<3 ∧ g.i≠g.j ∧ g.opposite<3 ∧ g.opposite≠g.mode := by
  obtain ⟨m,hm,h⟩ := List.mem_flatMap.1 hg
  obtain ⟨p,hp,h⟩ := List.mem_flatMap.1 h
  obtain ⟨ij,hij,h⟩ := List.mem_flatMap.1 h
  obtain ⟨b,hb,he⟩ := List.mem_map.1 h
  obtain ⟨hb3,hbm⟩ := List.mem_filter.1 hb
  obtain rfl := he
  have hi : ij.1<3 ∧ ij.2<3 ∧ ij.1≠ij.2 := by
    simp only [pointPairs,List.mem_cons,List.not_mem_nil,or_false] at hij
    rcases hij with rfl | rfl | rfl <;> decide
  exact ⟨List.mem_range.1 hm,List.mem_range.1 hp,hi.1,hi.2.1,hi.2.2,List.mem_range.1 hb3,by simpa using hbm⟩

end Sl3Rank.Sat.TwoEightsCapacity
#print axioms Sl3Rank.Sat.TwoEightsCapacity.guardTargets_facts
