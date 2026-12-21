import sl3_F_2.sem12_point5_live12_fresh_capacity18.Main

namespace Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
open Sem12PointFiveLive12FreshCapacity (semRecords liveSlot)
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

structure Row where
  low8 : ℤ
  liveLow11 : ℤ
  liveHigh13 : ℤ

def lowPoint (m x : ℕ) (s : St) : ℤ × St :=
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m) x s) (List.range 18) s
  let neg := e.1.map Neg.neg
  let low := counterRows neg 10 0 neg [] e.2
  (low.1.getD 9 0,low.2)

def pointCircuit (m : ℕ) (p : FlagRec) (s : St) : Row × St :=
  let u := lowPoint m p.x s
  let l := mapS (fun t s => liveSlot m t p s) (List.range 18) u.2
  let high := counterRows l.1 13 0 l.1 [] l.2
  let neg := l.1.map Neg.neg
  let low := counterRows neg 7 0 neg [] high.2
  (⟨u.1,low.1.getD 6 0,high.1.getD 12 0⟩,low.2)

def modeCircuit (m : ℕ) (s : St) : List Row × St := mapS (pointCircuit m) semRecords s
def guard (row : Row) : List ℤ := [row.low8,row.liveLow11,row.liveHigh13]
def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s) (q.1.flatten.map guard) q.2
def encode : St := append Sem12PointFiveLive12FreshCapacity.encode

end Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity
