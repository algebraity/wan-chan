import T_7_2.ordinary_pair_transformations.Flips
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators
namespace TanukiT72.PairTransformations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def ZeroTerm (t : Term) : Prop := t.first = 0 ∨ t.second = 0 ∨ t.output = 0

theorem zero_term_preserves (t : Term) (h : ZeroTerm t) : Equivalent [t] [] := by
  intro i j k
  rcases h with h | h | h <;> simp [coefficientSum, coefficient, h]

theorem merge_first_second_preserves (x y : Term)
    (hfirst : x.first = y.first) (hsecond : x.second = y.second) :
    Equivalent [x,y] [⟨x.first, x.second, x.output + y.output⟩] := by
  intro i j k
  have hx := congrFun hfirst.symm i
  have hy := congrFun hsecond.symm j
  simp [coefficientSum, coefficient, hx, hy, Pi.add_apply]
  ring

theorem merge_first_output_preserves (x y : Term)
    (hfirst : x.first = y.first) (houtput : x.output = y.output) :
    Equivalent [x,y] [⟨x.first, x.second + y.second, x.output⟩] := by
  intro i j k
  have hx := congrFun hfirst.symm i
  have hz := congrFun houtput.symm k
  simp [coefficientSum, coefficient, hx, hz, Pi.add_apply]
  ring

theorem merge_second_output_preserves (x y : Term)
    (hsecond : x.second = y.second) (houtput : x.output = y.output) :
    Equivalent [x,y] [⟨x.first + y.first, x.second, x.output⟩] := by
  intro i j k
  have hy := congrFun hsecond.symm j
  have hz := congrFun houtput.symm k
  simp [coefficientSum, coefficient, hy, hz, Pi.add_apply]
  ring

def pairMatrix (ps : List (Vec × Vec)) : Matrix (Fin 7) (Fin 7) F2 :=
  fun i j => (ps.map (fun p => p.1 i * p.2 j)).sum

def fixedGroup (slot : Slot) (a : Vec) (ps : List (Vec × Vec)) : List Term :=
  ps.map (fun p => match slot.val with
    | 0 => ⟨a, p.1, p.2⟩
    | 1 => ⟨p.1, a, p.2⟩
    | _ => ⟨p.1, p.2, a⟩)

theorem fixed_first_coefficient (a : Vec) (ps : List (Vec × Vec)) (i j k : Fin 7) :
    coefficientSum (fixedGroup 0 a ps) i j k = a i * pairMatrix ps j k := by
  induction ps with
  | nil => simp [coefficientSum, fixedGroup, pairMatrix]
  | cons p ps ih =>
    change coefficient ⟨a,p.1,p.2⟩ i j k + coefficientSum (fixedGroup 0 a ps) i j k =
      a i * (p.1 j * p.2 k + pairMatrix ps j k)
    rw [ih]
    simp only [coefficient]
    ring

theorem fixed_second_coefficient (a : Vec) (ps : List (Vec × Vec)) (i j k : Fin 7) :
    coefficientSum (fixedGroup 1 a ps) i j k = a j * pairMatrix ps i k := by
  induction ps with
  | nil => simp [coefficientSum, fixedGroup, pairMatrix]
  | cons p ps ih =>
    change coefficient ⟨p.1,a,p.2⟩ i j k + coefficientSum (fixedGroup 1 a ps) i j k =
      a j * (p.1 i * p.2 k + pairMatrix ps i k)
    rw [ih]
    simp only [coefficient]
    ring

theorem fixed_output_coefficient (a : Vec) (ps : List (Vec × Vec)) (i j k : Fin 7) :
    coefficientSum (fixedGroup 2 a ps) i j k = a k * pairMatrix ps i j := by
  induction ps with
  | nil => simp [coefficientSum, fixedGroup, pairMatrix]
  | cons p ps ih =>
    change coefficient ⟨p.1,p.2,a⟩ i j k + coefficientSum (fixedGroup 2 a ps) i j k =
      a k * (p.1 i * p.2 j + pairMatrix ps i j)
    rw [ih]
    simp only [coefficient]
    ring

theorem fixed_group_preserves (slot : Slot) (a : Vec) (old new : List (Vec × Vec))
    (h : pairMatrix old = pairMatrix new) :
    Equivalent (fixedGroup slot a old) (fixedGroup slot a new) := by
  intro i j k
  fin_cases slot
  · change coefficientSum (fixedGroup 0 a old) i j k = coefficientSum (fixedGroup 0 a new) i j k
    rw [fixed_first_coefficient, fixed_first_coefficient, h]
  · change coefficientSum (fixedGroup 1 a old) i j k = coefficientSum (fixedGroup 1 a new) i j k
    rw [fixed_second_coefficient, fixed_second_coefficient, h]
  · change coefficientSum (fixedGroup 2 a old) i j k = coefficientSum (fixedGroup 2 a new) i j k
    rw [fixed_output_coefficient, fixed_output_coefficient, h]

theorem matrix_rank_factorization (M : Matrix (Fin 7) (Fin 7) F2) :
    ∃ p q : Fin M.rank → Vec, ∀ i j : Fin 7, M i j = ∑ s, p s i * q s j := by
  let V := LinearMap.range M.mulVecLin
  let B : Module.Basis (Fin M.rank) F2 V := Module.finBasis F2 V
  let col (j : Fin 7) : V := ⟨M.col j, by
    refine ⟨Pi.single j 1, ?_⟩
    simp [Matrix.mulVecLin_apply, Matrix.mulVec_single_one]⟩
  refine ⟨(fun s => (B s).val), (fun s j => B.repr (col j) s), ?_⟩
  intro i j
  have h := congrArg (fun v : V => v.val i) (B.sum_repr (col j))
  simpa only [Submodule.coe_sum, Submodule.coe_smul, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul, col, Matrix.col_apply, mul_comm] using h.symm

theorem fixed_group_compression (slot : Slot) (a : Vec) (old : List (Vec × Vec)) :
    ∃ new : List (Vec × Vec), new.length = (pairMatrix old).rank ∧
      Equivalent (fixedGroup slot a old) (fixedGroup slot a new) := by
  obtain ⟨p, q, hpq⟩ := matrix_rank_factorization (pairMatrix old)
  let new := List.ofFn (fun s : Fin (pairMatrix old).rank => (p s, q s))
  refine ⟨new, by simp [new], fixed_group_preserves slot a old new ?_⟩
  ext i j
  simpa only [new, pairMatrix, List.map_ofFn, Fin.sum_ofFn, Function.comp_def] using hpq i j

theorem fixed_group_length (slot : Slot) (a : Vec) (ps : List (Vec × Vec)) :
    (fixedGroup slot a ps).length = ps.length := by simp [fixedGroup]

theorem replacement_length (front old new back : List Term) :
    (front ++ new ++ back).length + old.length =
      (front ++ old ++ back).length + new.length := by simp; omega

theorem replacement_shorter (front old new back : List Term) (h : new.length < old.length) :
    (front ++ new ++ back).length < (front ++ old ++ back).length := by simp; omega

#print axioms zero_term_preserves
#print axioms merge_first_second_preserves
#print axioms merge_first_output_preserves
#print axioms merge_second_output_preserves
#print axioms fixed_group_preserves
#print axioms matrix_rank_factorization
#print axioms fixed_group_compression
#print axioms replacement_shorter
end
end TanukiT72.PairTransformations
