import P_6_2.output_profile_row_sorting.Sorting

namespace TanukiP62.DistinctOutputProfile
open OutputProfileComparator
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem high_prefix_forced (x y : Word) (z : Aux) (h : constraints x y z) :
    z.p0=(canonical x y).p0 := by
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
  simp only [canonical,hh0,hh1,hh2,hh3,hh4,hh5,hd7,hd6,hd5,hd4,hd3,hd2,hd1]

/-- Kernel equality test on all 65536 actual primary word pairs. -/
theorem canonical_equality : ∀ x y : Word,
    ((canonical x y).p0 && !(Bool.xor (x 0) (y 0)))=decide (x=y) := by
  decide +kernel

def EqualityGates (x y : Word) (z : Aux) (low same : Bool) : Prop :=
  XorCNF (x 0) (y 0) low=true ∧ AndCNF z.p0 (!low) same=true

theorem equality_gates_sound (x y : Word) (z : Aux) (hc : constraints x y z)
    (low same : Bool) (h : EqualityGates x y z low same) : same=decide (x=y) := by
  have hd := (xor_cnf_exact _ _ _).mp h.1
  have he := (and_cnf_exact _ _ _).mp h.2
  rw [he,hd,high_prefix_forced x y z hc]
  exact canonical_equality x y

theorem equality_gates_extension (x y : Word) (z : Aux) (hc : constraints x y z) :
    EqualityGates x y z (Bool.xor (x 0) (y 0)) (decide (x=y)) := by
  refine ⟨(xor_cnf_exact _ _ _).mpr rfl,(and_cnf_exact _ _ _).mpr ?_⟩
  rw [high_prefix_forced x y z hc]
  exact (canonical_equality x y).symm

#print axioms high_prefix_forced
#print axioms canonical_equality
#print axioms equality_gates_sound
#print axioms equality_gates_extension
end TanukiP62.DistinctOutputProfile
