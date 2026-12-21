import sl3_F_2.rank4_low_direction_capacity18.Main
import sl3_F_2.minimal_pair_products18.Main

namespace Sl3Rank.Sat.MinimalPairProductsCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

def termPairs : List (ℕ × ℕ) := (List.range 18).flatMap fun s =>
  ((List.range 18).filter fun t => decide (s<t)).map fun t => (s,t)

def modePairs : List (ℕ × ℕ) := [(0,1),(0,2),(1,2)]

def modeDiff (p : ℕ × ℕ) (m : ℕ) (s : St) : List ℤ × St :=
  mapS (fun i => gXOR (TC.fLit shape18 p.1 m i) (TC.fLit shape18 p.2 m i)) (List.range 8) s

def pairDiff (p : ℕ × ℕ) (s : St) : List (List ℤ) × St := mapS (modeDiff p) (List.range 3) s

def guards (rows : List (List ℤ)) : List (List ℤ) :=
  modePairs.map fun p => rows.getD p.1 [] ++ rows.getD p.2 []

def append (s : St) : St :=
  let q := mapS pairDiff termPairs s
  forS (fun c s => addClause c s) (q.1.flatMap guards) q.2

def encode : St := append Rank4LowDirectionCapacity.encode

end Sl3Rank.Sat.MinimalPairProductsCapacity
