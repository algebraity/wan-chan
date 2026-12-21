import sl3_F_2.flag_commuting_no5_capacity18.Main
import sl3_F_2.flag_near5_exclusion18.Main

namespace Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

structure Row where
  low4 : ℤ
  high6 : ℤ
  live14 : ℤ

def pointCircuit (m : ℕ) (p : FlagRec) (s : St) : Row × St :=
  let u := FlagNearFiveUpper10Capacity.pointCircuit m p.x s
  let l := mapS (fun t s => FlagNearFiveLive16Capacity.liveSlot m t p s) (List.range 18) u.2
  let c := counterRows l.1 14 0 l.1 [] l.2
  (⟨u.1.low4,u.1.high6,c.1.getD 13 0⟩,c.2)

def modeCircuit (m : ℕ) (s : St) : List Row × St := mapS (pointCircuit m) flagRecords s

def pointGuard (row : Row) : List ℤ := [row.low4,row.high6]

def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s)
    (q.1.flatten.map pointGuard ++ q.1.flatten.map (fun row => [row.live14])) q.2

def encode : St := append FlagCommutingNo5Capacity.encode

end Sl3Rank.Sat.FlagNoFiveLive14FreshCapacity
