import sl3_F_2.radical_live_pairs_capacity18.Main

namespace Sl3Rank.Sat.Rank4LowDirectionCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def inactiveCircuit (m y : ℕ) (s : St) : ℤ × St :=
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m) y s) (List.range 18) s
  let lits := e.1.map Neg.neg
  let c := counterRows lits 12 0 lits [] e.2
  (c.1.getD 11 0,c.2)

def modeCircuit (m : ℕ) (s : St) : List ℤ × St := mapS (inactiveCircuit m) rank4 s

def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s) q.1 q.2

def encode : St := append RadicalLivePairsCapacity.encode

end Sl3Rank.Sat.Rank4LowDirectionCapacity
