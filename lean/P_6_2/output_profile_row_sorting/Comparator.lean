import P_6_2.encoding_semantics.BooleanField
import P_6_2.encoding_semantics.Gates

open scoped BigOperators

namespace TanukiP62.OutputProfileComparator

set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Aux where
  d7 : Bool
  d6 : Bool
  d5 : Bool
  d4 : Bool
  d3 : Bool
  d2 : Bool
  d1 : Bool
  p5 : Bool
  p4 : Bool
  p3 : Bool
  p2 : Bool
  p1 : Bool
  p0 : Bool

abbrev Word := Fin 8 → Bool

def unsigned (x : Word) : Nat := ∑ i : Fin 8, (if x i then 1 else 0) * 2 ^ i.val

def bit (x : Word) (i : Fin 8) : Bool := x i

def canonical (x y : Word) : Aux :=
  let d7 := Bool.xor (bit x 7) (bit y 7)
  let d6 := Bool.xor (bit x 6) (bit y 6)
  let d5 := Bool.xor (bit x 5) (bit y 5)
  let d4 := Bool.xor (bit x 4) (bit y 4)
  let d3 := Bool.xor (bit x 3) (bit y 3)
  let d2 := Bool.xor (bit x 2) (bit y 2)
  let d1 := Bool.xor (bit x 1) (bit y 1)
  let p5 := !d7 && !d6
  let p4 := p5 && !d5
  let p3 := p4 && !d4
  let p2 := p3 && !d3
  let p1 := p2 && !d2
  let p0 := p1 && !d1
  ⟨d7,d6,d5,d4,d3,d2,d1,p5,p4,p3,p2,p1,p0⟩

def clauses (x y : Word) (z : Aux) : Bool :=
  Clause2 (!(bit x 7)) (bit y 7) &&
  Clause3 z.d7 (!(bit x 6)) (bit y 6) &&
  Clause3 (!z.p5) (!(bit x 5)) (bit y 5) &&
  Clause3 (!z.p4) (!(bit x 4)) (bit y 4) &&
  Clause3 (!z.p3) (!(bit x 3)) (bit y 3) &&
  Clause3 (!z.p2) (!(bit x 2)) (bit y 2) &&
  Clause3 (!z.p1) (!(bit x 1)) (bit y 1) &&
  Clause3 (!z.p0) (!(bit x 0)) (bit y 0)

def constraints (x y : Word) (z : Aux) : Prop :=
  XorCNF (bit x 7) (bit y 7) z.d7 = true ∧
  XorCNF (bit x 6) (bit y 6) z.d6 = true ∧
  XorCNF (bit x 5) (bit y 5) z.d5 = true ∧
  XorCNF (bit x 4) (bit y 4) z.d4 = true ∧
  XorCNF (bit x 3) (bit y 3) z.d3 = true ∧
  XorCNF (bit x 2) (bit y 2) z.d2 = true ∧
  XorCNF (bit x 1) (bit y 1) z.d1 = true ∧
  AndCNF (!z.d7) (!z.d6) z.p5 = true ∧
  AndCNF z.p5 (!z.d5) z.p4 = true ∧
  AndCNF z.p4 (!z.d4) z.p3 = true ∧
  AndCNF z.p3 (!z.d3) z.p2 = true ∧
  AndCNF z.p2 (!z.d2) z.p1 = true ∧
  AndCNF z.p1 (!z.d1) z.p0 = true ∧
  clauses x y z = true

/-- Exhaustive kernel evaluation of all 65,536 primary input pairs. -/
theorem canonical_clauses_exact : ∀ x y : Word,
    clauses x y (canonical x y) = true ↔ unsigned x ≤ unsigned y := by
  decide +kernel

theorem constraints_force_clauses (x y : Word) (z : Aux)
    (h : constraints x y z) : clauses x y (canonical x y) = true := by
  rcases h with ⟨h7,h6,h5,h4,h3,h2,h1,hp5,hp4,hp3,hp2,hp1,hp0,hc⟩
  have hd7 := (xor_cnf_exact _ _ _).mp h7
  have hd6 := (xor_cnf_exact _ _ _).mp h6
  have hd5 := (xor_cnf_exact _ _ _).mp h5
  have hd4 := (xor_cnf_exact _ _ _).mp h4
  have hd3 := (xor_cnf_exact _ _ _).mp h3
  have hd2 := (xor_cnf_exact _ _ _).mp h2
  have hd1 := (xor_cnf_exact _ _ _).mp h1
  have hh5 := (and_cnf_exact _ _ _).mp hp5
  have hh4 := (and_cnf_exact _ _ _).mp hp4
  have hh3 := (and_cnf_exact _ _ _).mp hp3
  have hh2 := (and_cnf_exact _ _ _).mp hp2
  have hh1 := (and_cnf_exact _ _ _).mp hp1
  have hh0 := (and_cnf_exact _ _ _).mp hp0
  simpa only [clauses, canonical, hh0, hh1, hh2, hh3, hh4, hh5, hd7, hd6, hd5, hd4, hd3, hd2, hd1] using hc

/-- The exact comparator admits an auxiliary extension iff unsigned x≤y. -/
theorem comparator_exact (x y : Word) :
    (∃ z : Aux, constraints x y z) ↔ unsigned x ≤ unsigned y := by
  constructor
  · rintro ⟨z,hz⟩
    exact (canonical_clauses_exact x y).mp (constraints_force_clauses x y z hz)
  · intro h
    refine ⟨canonical x y, ?_⟩
    have hc := (canonical_clauses_exact x y).mpr h
    simp only [constraints, xor_cnf_exact, and_cnf_exact, canonical] at *
    exact ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,hc⟩

#print axioms comparator_exact

end TanukiP62.OutputProfileComparator
