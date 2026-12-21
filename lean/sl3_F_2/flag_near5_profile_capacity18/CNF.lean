import sl3_F_2.minimal_pair_products_capacity18.Main
import sl3_F_2.flag_near5_live_profile18.Main

namespace Sl3Rank.Sat.FlagNearFiveProfileCapacity
open TC SharedCounters Sl3Rank.Sl3 PC
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

structure Row where
  low4 : ℤ
  high6 : ℤ
  exact5 : ℤ
  inactive5 : ℤ

instance : Inhabited Row := ⟨⟨0,0,0,0⟩⟩

def pointCircuit (m x : ℕ) (s : St) : Row × St :=
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m) x s) (List.range 18) s
  let high := counterRows e.1 6 0 e.1 [] e.2
  let neg := e.1.map Neg.neg
  let low := counterRows neg 14 0 neg [] high.2
  let g := gAND (high.1.getD 4 0) (low.1.getD 12 0) low.2
  (⟨low.1.getD 13 0,high.1.getD 5 0,g.1,low.1.getD 4 0⟩,g.2)

def modeCircuit (m : ℕ) (s : St) : List Row × St := mapS (pointCircuit m) flagsL s

def ownRow (tables : List (List Row)) (m i : ℕ) : Row := (tables.getD m []).getD i default

def others (m : ℕ) : List ℕ := (List.range 3).filter fun n => decide (n≠m)

def nonfive (r : Row) : List ℤ := [r.low4,r.high6]

def guardsAt (tables : List (List Row)) (i : ℕ) : List (List ℤ) :=
  ((List.range 3).map fun m => nonfive (ownRow tables m i) ++
    (others m).map (fun n => (ownRow tables n i).exact5)) ++
  [(List.range 3).flatMap fun m => nonfive (ownRow tables m i)] ++
  ((List.range 3).map fun m => ((others m).flatMap fun n => nonfive (ownRow tables n i)) ++
    [(ownRow tables m i).inactive5])

def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s) ((List.range 21).flatMap (guardsAt q.1)) q.2

def encode : St := append MinimalPairProductsCapacity.encode

end Sl3Rank.Sat.FlagNearFiveProfileCapacity
