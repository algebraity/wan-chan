import sl3_F_2.minimal_restriction_live18.Basis
import sl3_F_2.two_eights_capacity18.Main

namespace Sl3Rank.Sat.FlagLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix MinimalLive
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

def orGate (a b : ℤ) (s : St) : ℤ × St :=
  let q := gAND (-a) (-b) s
  (-q.1,q.2)

def orFold (a : ℤ) : List ℤ → St → ℤ × St
  | [],s => (a,s)
  | b::bs,s => let q := orGate a b s;orFold q.1 bs q.2

def orAll (lits : List ℤ) (s : St) : ℤ × St := orFold (lits.getD 0 0) (lits.drop 1) s

def slotCircuit (m t : ℕ) (p : FlagRec) (s : St) : (ℤ × ℤ) × St :=
  let a := evaluation (TC.factorLits shape18 t m) p.x s
  let b := mapS (fun y s => evaluation (TC.factorLits shape18 t m) y s) p.rows a.2
  let l := orAll b.1 b.2
  ((a.1,l.1),l.2)

structure Row where
  active : List ℤ
  live : List ℤ
  weight5 : ℤ
  inactive13 : ℤ
  live14 : ℤ

def counterRow (qs : List (ℤ × ℤ)) (s : St) : Row × St :=
  let active := qs.map Prod.fst
  let live := qs.map Prod.snd
  let a := atLeast active 5 s
  let b := atLeast (active.map Neg.neg) 13 a.2
  let c := atLeast live 14 b.2
  (⟨active,live,a.1,b.1,c.1⟩,c.2)

def flagCircuit (m : ℕ) (p : FlagRec) (s : St) : Row × St :=
  let q := mapS (fun t s => slotCircuit m t p s) (List.range 18) s
  counterRow q.1 q.2

attribute [irreducible] counterRow

theorem flagRecords_length : flagRecords.length=21 := by decide +kernel

def firstFlag : FlagRec := flagRecords[0]'(by rw [flagRecords_length];omega)
def flagAt (i : ℕ) : FlagRec := flagRecords.getD i firstFlag

theorem flagAt_mem {i : ℕ} (hi : i<21) : flagAt i∈flagRecords := by
  unfold flagAt
  have hlen : i<flagRecords.length := by rwa [flagRecords_length]
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hlen]
  exact List.getElem_mem _

def modeCircuit (m : ℕ) (s : St) : List Row × St :=
  mapS (fun i s => flagCircuit m (flagAt i) s) (List.range 21) s

def tablesCircuit (s : St) : List (List Row) × St := mapS modeCircuit (List.range 3) s

def emptyRow : Row := ⟨[],[],0,0,0⟩
def tableRow (tables : List (List Row)) (m i : ℕ) : Row := (tables.getD m []).getD i emptyRow

structure GuardKey where
  mode : ℕ
  flag : ℕ
  opposite : ℕ
deriving DecidableEq

def guardTargets : List GuardKey :=
  (List.range 3).flatMap fun m => (List.range 21).flatMap fun i =>
    ((List.range 3).filter fun b => b≠m).map fun b => ⟨m,i,b⟩

def highGuard (tables : List (List Row)) (g : GuardKey) : List ℤ :=
  [(tableRow tables g.mode g.flag).inactive13,(tableRow tables g.opposite g.flag).live14]

def tightGuard (tables : List (List Row)) (g : GuardKey) (t : ℕ) : List ℤ :=
  [(tableRow tables g.mode g.flag).weight5,(tableRow tables g.mode g.flag).active.getD t 0,
    (tableRow tables g.opposite g.flag).live.getD t 0]

def append (s : St) : St :=
  let t := tablesCircuit s
  let h := TwoEightsCapacity.appendClauses (guardTargets.map (highGuard t.1)) t.2
  TwoEightsCapacity.appendClauses
    (guardTargets.flatMap fun g => (List.range 18).map (tightGuard t.1 g)) h

def encode : St := append TwoEightsCapacity.encode
attribute [irreducible] modeCircuit tablesCircuit

theorem guardTargets_facts (g : GuardKey) (hg : g∈guardTargets) :
    g.mode<3 ∧ g.flag<21 ∧ g.opposite<3 ∧ g.opposite≠g.mode := by
  obtain ⟨m,hm,h⟩ := List.mem_flatMap.1 hg
  obtain ⟨i,hi,h⟩ := List.mem_flatMap.1 h
  obtain ⟨b,hb,rfl⟩ := List.mem_map.1 h
  obtain ⟨hb3,hbm⟩ := List.mem_filter.1 hb
  exact ⟨List.mem_range.1 hm,List.mem_range.1 hi,List.mem_range.1 hb3,by simpa using hbm⟩

end Sl3Rank.Sat.FlagLive14Capacity
