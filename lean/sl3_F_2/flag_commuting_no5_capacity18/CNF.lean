import sl3_F_2.flag_near5_live16_capacity18.Main
import sl3_F_2.flag_near5_double_ten_residual18.CrossMode

namespace Sl3Rank.Sat.FlagCommutingNo5Capacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive Bits PC
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

abbrev CachedRow := FlagNearFiveLive16Capacity.Row
def cached := mapS FlagNearFiveLive16Capacity.modeCircuit (List.range 3) FlagNearFiveLower10Capacity.encode

def pairs : List (ℕ × ℕ) := [(0,1), (0,2), (0,9), (0,10), (1,2), (1,4), (1,5), (2,15), (2,16), (3,4), (3,6), (3,7), (3,8), (4,5), (4,6), (5,12), (5,13), (6,18), (6,19), (7,8), (7,9), (7,11), (8,15), (8,17), (9,10), (9,11), (10,18), (10,20), (11,12), (11,14), (12,13), (12,14), (13,17), (13,20), (14,16), (14,19), (15,16), (15,17), (16,19), (17,20), (18,19), (18,20)]

def flagAt (i : ℕ) : FlagRec := flagRecords.getD i ⟨0,[]⟩
def rowAt (m i : ℕ) : CachedRow := (cached.1.getD m []).getD i ⟨0,0,0⟩
def guard (p : ℕ × ℕ) (m n : ℕ) : List ℤ :=
  [(rowAt m p.1).low4,(rowAt m p.1).high6,(rowAt n p.2).low4,(rowAt n p.2).high6]
def clauses : List (List ℤ) := pairs.flatMap fun p => (List.range 3).flatMap fun m => (List.range 3).map fun n => guard p m n

def encode : St := forS (fun c s => addClause c s) clauses FlagNearFiveLive16Capacity.encode

theorem pairs_ready : ∀ p∈pairs,p.1<21 ∧ p.2<21 ∧
    (flagAt p.1).x∈flagsL ∧ (flagAt p.2).x∈flagsL ∧ (flagAt p.1).x≠(flagAt p.2).x ∧
    vec 8 (flagAt p.2).x∈radical tau (vec 8 (flagAt p.1).x) := by
  simp only [mem_radical]
  decide +kernel

end Sl3Rank.Sat.FlagCommutingNo5Capacity
#print axioms Sl3Rank.Sat.FlagCommutingNo5Capacity.pairs_ready
