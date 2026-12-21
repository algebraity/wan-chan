import sl3_F_2.triangle_free_min6_blocked_lifts18.Data

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

def shape : TC.Shp := ⟨35,0,1⟩
def rawRow (t : ℕ) : List ℤ := (List.range 7).map fun i => ((7*t+i+1 : ℕ) : ℤ)
def truthCircuit (s : St) : ℤ × St :=
  let q := newVar (.input 35) s
  (q.1,addClause [q.1] q.2)
def nonzeroCircuit (s : St) : St := forS (fun t s => addClause (rawRow t) s) (List.range 5) s

def orderCircuit (t : ℕ) (s : St) : St :=
  let a := rawRow t
  let b := rawRow (t+1)
  let s' := lexLe a.reverse b.reverse s
  let q := mapS (fun p s => gXOR p.1 p.2 s) (a.zip b) s'
  addClause q.1 q.2

def ordersCircuit (s : St) : St := forS orderCircuit (List.range 4) s

def exactKey (x k : ℕ) : ℕ := 36+6*x+k

def directionCircuit (truth : ℤ) (d : Direction) (s : St) : (ℤ × ℤ) × St :=
  let e := mapS (fun t s => evaluation (rawRow t) d.x s) (List.range 5) s
  if d.weight=4 then
    let s' := AffineCap12.appendCs (((List.range 32).filter fun m => maskCount m∉[2,3,4]).map (forbid e.1)) e.2
    let a := exactly e.1 2 (exactKey d.x 2) s'
    let b := exactly e.1 4 (exactKey d.x 4) a.2
    ((a.1,b.1),b.2)
  else
    let a := exactly e.1 0 (exactKey d.x 0) e.2
    ((a.1,-truth),a.2)

def flagsFrom (truth : ℤ) : List Direction → List (ℤ × ℤ) → ℕ → ℤ
  | d::ds,p::ps,z => if d.x=z/2 then (if z%2=0 then p.1 else p.2) else flagsFrom truth ds ps z
  | _,_,_ => -truth

def flag (truth : ℤ) (ds : List Direction) (ps : List (ℤ × ℤ)) (z : ℕ) : ℤ :=
  if z=1 then truth else flagsFrom truth ds ps z

def tripleClause (truth : ℤ) (ds : List Direction) (ps : List (ℤ × ℤ)) (g : ℕ × ℕ × ℕ) : List ℤ :=
  [-flag truth ds ps g.1,-flag truth ds ps g.2.1,-flag truth ds ps g.2.2]

def oddCircuit (s : St) : St :=
  let q := mapS (fun i s => xorAll ((List.range 5).map fun t => ((7*t+i+1 : ℕ) : ℤ)) s) (List.range 7) s
  addClause q.1 q.2

def blockClause (r : List ℕ) : List ℤ :=
  (List.range 5).flatMap fun t => (List.range 7).map fun i =>
    let l : ℤ := ((7*t+i+1 : ℕ) : ℤ)
    if (r.getD t 0).testBit i then -l else l

def encode (k : Fin 2) : St :=
  let a := truthCircuit (TC.stInputs shape)
  let b := nonzeroCircuit a.2
  let c := ordersCircuit b
  let d := mapS (directionCircuit a.1) (directions k) c
  let e := AffineCap12.appendCs ((triples k).map (tripleClause a.1 (directions k) d.1)) d.2
  let f := oddCircuit e
  AffineCap12.appendCs ((listed k).map blockClause) f

end Sl3Rank.Sat.TriangleFreeLifts
