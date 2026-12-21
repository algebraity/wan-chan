import sl3_F_2.flag_six_common_lines_capacity18.Rebase
import sl3_F_2.flag_slack_lines18.Main

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

structure PointRow where
  active : List ℤ
  low5 : ℤ
  high7 : ℤ
  deriving Inhabited

def pointCircuit (m : ℕ) (p : FlagRec) (s : St) : PointRow × St :=
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m) p.x s) (List.range 18) s
  let high := counterRows e.1 7 0 e.1 [] e.2
  let neg := e.1.map Neg.neg
  let low := counterRows neg 13 0 neg [] high.2
  (⟨e.1,low.1.getD 12 0,high.1.getD 6 0⟩,low.2)

def pointMode (m : ℕ) (s : St) : List PointRow × St := mapS (pointCircuit m) flagRecords s

def projectedTerm (m : ℕ) (p : FlagRec) (t : ℕ) (s : St) : List ℤ × St :=
  mapS (fun x s => evaluation (TC.factorLits shape18 t m) x s) p.rows s

def projectedFlag (m : ℕ) (p : FlagRec) (s : St) : List (List ℤ) × St :=
  mapS (projectedTerm m p) (List.range 18) s

def projectedMode (m : ℕ) (s : St) : List (List (List ℤ)) × St := mapS (projectedFlag m) flagRecords s

def ownPoint (tables : List (List PointRow)) (m i : ℕ) : PointRow := (tables.getD m []).getD i default

def ownProjection (tables : List (List (List (List ℤ)))) (m i t j : ℕ) : ℤ :=
  (((tables.getD m []).getD i []).getD t []).getD j 0

def others (m : ℕ) : List ℕ := (List.range 3).filter fun n => decide (n≠m)

def lineKey (base i m k j : ℕ) : ℕ := base+44*(3*i+m)+4*k+j
def markerKey (base i m k t : ℕ) : ℕ := base+44*(3*i+m)+8+18*k+t

def freshLine (base i m k : ℕ) (s : St) : List ℤ × St :=
  mapS (fun j s => newVar (.input (lineKey base i m k j)) s) (List.range 4) s

def freshMarkers (base i m k : ℕ) (s : St) : List ℤ × St :=
  mapS (fun t s => newVar (.input (markerKey base i m k t)) s) (List.range 18) s

def projectionGuards (projections : List (List (List (List ℤ)))) (i mode : ℕ)
    (bypass active line markers : List ℤ) : List (List ℤ) :=
  (List.range 18).flatMap fun t =>
    let localGuards := bypass++[-active.getD t 0]
    let marker := markers.getD t 0
    (List.range 4).flatMap fun j =>
      let l := line.getD j 0
      let value := ownProjection projections mode i t j
      [localGuards++[-marker,-l,value],localGuards++[marker,-value],localGuards++[l,-value]]

def supportCircuit (points : List (List PointRow)) (projections : List (List (List (List ℤ))))
    (i m : ℕ) (lines markers : List (List ℤ)) (k : ℕ) (s : St) :
    (List (List ℤ) × List ℤ) × St :=
  let row := ownPoint points m i
  let bypass := [row.low5,row.high7]
  let line := lines.getD k []
  let marks := markers.getD k []
  let mode := (others m).getD k 0
  let live := mapS (fun pair s => gAND pair.1 pair.2 s) (row.active.zip marks) s
  let threshold := counterRows live.1 2 0 live.1 [] live.2
  let guards := [bypass++line]++projectionGuards projections i mode bypass row.active line marks++
    [bypass++[threshold.1.getD 1 0]]
  ((guards,live.1),threshold.2)

def blockCircuit (points : List (List PointRow)) (projections : List (List (List (List ℤ))))
    (base : ℕ) (pair : ℕ × ℕ) (s : St) : List (List ℤ) × St :=
  let i := pair.1
  let m := pair.2
  let lines := mapS (freshLine base i m) (List.range 2) s
  let markers := mapS (freshMarkers base i m) (List.range 2) lines.2
  let supports := mapS (supportCircuit points projections i m lines.1 markers.1) (List.range 2) markers.2
  let both := mapS (fun pair s => gAND pair.1 pair.2 s)
    (((supports.1.getD 0 ([],[])).2).zip ((supports.1.getD 1 ([],[])).2)) supports.2
  let parity := xorAll both.1 both.2
  let row := ownPoint points m i
  ((supports.1.flatMap fun q => q.1)++[[row.low5,row.high7,-parity.1]],parity.2)

def append (s : St) : St :=
  let points := mapS pointMode (List.range 3) s
  let projections := mapS projectedMode (List.range 3) points.2
  let blocks := mapS (blockCircuit points.1 projections.1 s.n)
    ((List.range 21).flatMap fun i => (List.range 3).map fun m => (i,m)) projections.2
  forS (fun c s => addClause c s) blocks.1.flatten blocks.2

def encode : St := append (InputRebase.rebase FlagNearFiveUpper10Capacity.encode)

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
