import sl3_F_2.flag_six_common_lines_capacity18_continuation.Main

namespace Sl3Rank.Sat.FlagNearFiveLower10Capacity
open TC SharedCounters Sl3Rank.Sl3 PC
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

structure Row where
  low4 : ℤ
  high6 : ℤ
  high10 : ℤ

instance : Inhabited Row := ⟨⟨0,0,0⟩⟩

def pointCircuit (m x : ℕ) (s : St) : Row × St :=
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m) x s) (List.range 18) s
  let high := counterRows e.1 10 0 e.1 [] e.2
  let neg := e.1.map Neg.neg
  let low := counterRows neg 14 0 neg [] high.2
  (⟨low.1.getD 13 0,high.1.getD 5 0,high.1.getD 9 0⟩,low.2)

def modeCircuit (m : ℕ) (s : St) : List Row × St := mapS (pointCircuit m) flagsL s

def ownRow (tables : List (List Row)) (m i : ℕ) : Row := (tables.getD m []).getD i default

def others (m : ℕ) : List ℕ := (List.range 3).filter fun n => decide (n≠m)

def nonfive (r : Row) : List ℤ := [r.low4,r.high6]

def guardsAt (tables : List (List Row)) (i : ℕ) : List (List ℤ) :=
  (List.range 3).map fun m => ((others m).flatMap fun n => nonfive (ownRow tables n i)) ++
    [(ownRow tables m i).high10]

def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s) ((List.range 21).flatMap (guardsAt q.1)) q.2

def encode : St := append FlagSixCommonLinesCapacity.encode

end Sl3Rank.Sat.FlagNearFiveLower10Capacity
