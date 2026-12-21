import sl3_F_2.sem12_point5_live12_fresh_capacity18.Geometry

namespace Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

structure Row where
  low4 : ℤ
  high6 : ℤ
  liveLow11 : ℤ
  liveHigh13 : ℤ

def liveSlot (m t : ℕ) (p : FlagRec) (s : St) : ℤ × St :=
  let q := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows s
  FlagLive14Capacity.orAll q.1 q.2

def pointCircuit (m : ℕ) (p : FlagRec) (s : St) : Row × St :=
  let u := FlagNearFiveUpper10Capacity.pointCircuit m p.x s
  let l := mapS (fun t s => liveSlot m t p s) (List.range 18) u.2
  let high := counterRows l.1 13 0 l.1 [] l.2
  let neg := l.1.map Neg.neg
  let low := counterRows neg 7 0 neg [] high.2
  (⟨u.1.low4,u.1.high6,low.1.getD 6 0,high.1.getD 12 0⟩,low.2)

def modeCircuit (m : ℕ) (s : St) : List Row × St := mapS (pointCircuit m) semRecords s

def guard (row : Row) : List ℤ := [row.low4,row.high6,row.liveLow11,row.liveHigh13]

def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s) (q.1.flatten.map guard) q.2

def encode : St := append FlagNoFiveLive14FreshCapacity.encode

end Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity
