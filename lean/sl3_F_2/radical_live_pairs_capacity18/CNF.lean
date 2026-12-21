import sl3_F_2.radical_live_pairs19.Main
import sl3_F_2.regular_tight_live_capacity18.Main

namespace Sl3Rank.Sat.RadicalLivePairsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RadicalLivePairs
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

def slotCircuit (m t : ℕ) (p : Rec) (s : St) : ℤ × St :=
  let b := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows s
  FlagLive14Capacity.orAll b.1 b.2

def recordCircuit (m : ℕ) (p : Rec) (s : St) : ℤ × St :=
  let q := mapS (fun t s => slotCircuit m t p s) (List.range 18) s
  atLeast q.1 p.liveLower q.2

attribute [irreducible] recordCircuit

def firstRecord : Rec := records[0]'(by rw [records_length];omega)
def recordAt (i : ℕ) : Rec := records.getD i firstRecord
theorem recordAt_mem {i : ℕ} (hi : i<190) : recordAt i∈records := by
  unfold recordAt
  have hlen : i<records.length := by rwa [records_length]
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hlen]
  exact List.getElem_mem _

def modeCircuit (m : ℕ) (s : St) : List ℤ × St :=
  mapS (fun i s => recordCircuit m (recordAt i) s) (List.range 190) s
def tablesCircuit (s : St) : List (List ℤ) × St := mapS modeCircuit (List.range 3) s
def tableRow (tables : List (List ℤ)) (m i : ℕ) : ℤ := (tables.getD m []).getD i 0

structure GuardKey where
  record : ℕ
  left : ℕ
  right : ℕ
deriving DecidableEq
def guardTargets : List GuardKey := (List.range 190).flatMap fun i =>
  [⟨i,0,1⟩,⟨i,0,2⟩,⟨i,1,2⟩]
def guardClause (tables : List (List ℤ)) (g : GuardKey) : List ℤ :=
  [tableRow tables g.left g.record,tableRow tables g.right g.record]
def append (s : St) : St :=
  let t := tablesCircuit s
  TwoEightsCapacity.appendClauses (guardTargets.map (guardClause t.1)) t.2
def encode : St := append RegularTightLiveCapacity.encode
attribute [irreducible] modeCircuit tablesCircuit

theorem guardTargets_facts (g : GuardKey) (hg : g∈guardTargets) :
    g.record<190 ∧ ((g.left=0 ∧ g.right=1) ∨ (g.left=0 ∧ g.right=2) ∨ (g.left=1 ∧ g.right=2)) := by
  obtain ⟨i,hi,hg⟩ := List.mem_flatMap.1 hg
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hg
  rcases hg with rfl | rfl | rfl <;> simp [List.mem_range.1 hi]

end Sl3Rank.Sat.RadicalLivePairsCapacity
