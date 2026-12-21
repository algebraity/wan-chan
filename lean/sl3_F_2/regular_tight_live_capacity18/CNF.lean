import sl3_F_2.regular_tight_live18.Main
import sl3_F_2.flag_live14_capacity18.Main

namespace Sl3Rank.Sat.RegularTightLiveCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RegularTightLive
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

def slotCircuit (m t : ℕ) (p : Rec) (s : St) : (ℤ × ℤ) × St :=
  let a := evaluation (TC.factorLits shape18 t m) p.x s
  let b := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows a.2
  let l := FlagLive14Capacity.orAll b.1 b.2
  ((a.1,l.1),l.2)

def counterRow (qs : List (ℤ × ℤ)) (p : Rec) (s : St) : (ℤ × ℤ) × St :=
  let a := atLeast (qs.map Prod.fst) (p.d+1) s
  let b := atLeast (qs.map Prod.snd) p.liveLower a.2
  ((a.1,b.1),b.2)

def recordCircuit (m : ℕ) (p : Rec) (s : St) : (ℤ × ℤ) × St :=
  let q := mapS (fun t s => slotCircuit m t p s) (List.range 18) s
  counterRow q.1 p q.2

attribute [irreducible] counterRow

theorem records_length : records.length=210 := records_counts.1
def firstRecord : Rec := records[0]'(by rw [records_length];omega)
def recordAt (i : ℕ) : Rec := records.getD i firstRecord
theorem recordAt_mem {i : ℕ} (hi : i<210) : recordAt i∈records := by
  unfold recordAt
  have hlen : i<records.length := by rwa [records_length]
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hlen]
  exact List.getElem_mem _

def modeCircuit (m : ℕ) (s : St) : List (ℤ × ℤ) × St :=
  mapS (fun i s => recordCircuit m (recordAt i) s) (List.range 210) s
def tablesCircuit (s : St) : List (List (ℤ × ℤ)) × St := mapS modeCircuit (List.range 3) s
def tableRow (tables : List (List (ℤ × ℤ))) (m i : ℕ) : ℤ × ℤ := (tables.getD m []).getD i (0,0)

structure GuardKey where
  mode : ℕ
  record : ℕ
  opposite : ℕ
deriving DecidableEq
def guardTargets : List GuardKey :=
  (List.range 3).flatMap fun m => (List.range 210).flatMap fun i =>
    ((List.range 3).filter fun b => b≠m).map fun b => ⟨m,i,b⟩
def guardClause (tables : List (List (ℤ × ℤ))) (g : GuardKey) : List ℤ :=
  [(tableRow tables g.mode g.record).1,(tableRow tables g.opposite g.record).2]
def append (s : St) : St :=
  let t := tablesCircuit s
  TwoEightsCapacity.appendClauses (guardTargets.map (guardClause t.1)) t.2
def encode : St := append FlagLive14Capacity.encode
attribute [irreducible] modeCircuit tablesCircuit

theorem guardTargets_facts (g : GuardKey) (hg : g∈guardTargets) :
    g.mode<3 ∧ g.record<210 ∧ g.opposite<3 ∧ g.opposite≠g.mode := by
  obtain ⟨m,hm,h⟩ := List.mem_flatMap.1 hg
  obtain ⟨i,hi,h⟩ := List.mem_flatMap.1 h
  obtain ⟨b,hb,rfl⟩ := List.mem_map.1 h
  obtain ⟨hb3,hbm⟩ := List.mem_filter.1 hb
  exact ⟨List.mem_range.1 hm,List.mem_range.1 hi,List.mem_range.1 hb3,by simpa using hbm⟩

end Sl3Rank.Sat.RegularTightLiveCapacity
