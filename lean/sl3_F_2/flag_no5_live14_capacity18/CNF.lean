import sl3_F_2.flag_commuting_no5_capacity18.Main
import sl3_F_2.flag_near5_exclusion18.Main

namespace Sl3Rank.Sat.FlagNoFiveLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- These are the exact stage-seventeen point-counter literals already in
the admitted stage-eighteen prefix. No original term is reordered here. -/
def pointGuard (m i : ℕ) : List ℤ :=
  [(FlagCommutingNo5Capacity.rowAt m i).low4,
   (FlagCommutingNo5Capacity.rowAt m i).high6]

def pointClauses : List (List ℤ) :=
  (List.range 3).flatMap fun m => (List.range 21).map (pointGuard m)

/-- Rebuild only the unconditional live-fourteen circuit from the raw
factor bits. The original eighteen slots and all four fixed radical rows
are preserved. There are no fresh existential mathematical witnesses. -/
def liveCircuit (m : ℕ) (p : FlagRec) (s : St) : ℤ × St :=
  let l := mapS (fun t s => FlagNearFiveLive16Capacity.liveSlot m t p s)
    (List.range 18) s
  let c := counterRows l.1 14 0 l.1 [] l.2
  (c.1.getD 13 0,c.2)

def modeCircuit (m : ℕ) (s : St) : List ℤ × St := mapS (liveCircuit m) flagRecords s

def append (s : St) : St :=
  let q := mapS modeCircuit (List.range 3) s
  forS (fun c s => addClause c s)
    (pointClauses ++ q.1.flatten.map (fun z => [z])) q.2

def encode : St := append FlagCommutingNo5Capacity.encode

end Sl3Rank.Sat.FlagNoFiveLive14Capacity
