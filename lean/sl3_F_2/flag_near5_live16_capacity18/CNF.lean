import sl3_F_2.flag_near5_lower10_capacity18.Main
import sl3_F_2.flag_near5_commuting_strict_live16_18.Main

namespace Sl3Rank.Sat.FlagNearFiveLive16Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000

structure Row where
  low4 : ℤ
  high6 : ℤ
  live16 : ℤ
instance : Inhabited Row := ⟨⟨0,0,0⟩⟩

def liveSlot (m t : ℕ) (p : FlagRec) (s : St) : ℤ × St :=
  let q := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows s
  FlagLive14Capacity.orAll q.1 q.2

def pointCircuit (m : ℕ) (p : FlagRec) (s : St) : Row × St :=
  let u := FlagNearFiveUpper10Capacity.pointCircuit m p.x s
  let l := mapS (fun t s => liveSlot m t p s) (List.range 18) u.2
  let c := counterRows l.1 16 0 l.1 [] l.2
  (⟨u.1.low4,u.1.high6,c.1.getD 15 0⟩,c.2)

def modeCircuit (m : ℕ) (s : St) : List Row × St := mapS (pointCircuit m) flagRecords s

def guard (row : Row) : List ℤ := [row.low4,row.high6,row.live16]

def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s) (q.1.flatten.map guard) q.2

def encode : St := append FlagNearFiveLower10Capacity.encode

end Sl3Rank.Sat.FlagNearFiveLive16Capacity
