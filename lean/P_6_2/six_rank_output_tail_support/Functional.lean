import P_6_2.six_rank_output_tail_support.Data
import P_6_2.all_nonzero_input_tail_support.Complete
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators
namespace TanukiP62.AlternatingMiddleOutput
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def h (w : VecOut) : F2 := w 3 + w 5 + w 7

def bit (mask coordinate : Nat) : F2 := ((mask / 2 ^ coordinate) % 2 : Nat)
def baseCovector : VecOut := ![0,0,0,1,0,1,0,1,0,0,0]

theorem base_actual_mask : ∀ k : Fin 11, baseCovector k = bit 168 k.val := by
  unfold baseCovector bit
  decide +kernel

def adjusted (c : Fin 3 → F2) : VecOut := fun k =>
  baseCovector k + ∑ a : Fin 3, c a * weights a k

def contraction (q : VecOut) : Matrix (Fin 6) (Fin 6) F2 :=
  fun i j => q ⟨i.val + j.val,by omega⟩

def coefficientIndex (c : Fin 3 → F2) : Fin 8 :=
  ⟨(if c 0 = 1 then 4 else 0) + (if c 1 = 1 then 2 else 0) + (if c 2 = 1 then 1 else 0),by
    split_ifs <;> omega⟩

def savedInverse (c : Fin 3 → F2) : Matrix (Fin 6) (Fin 6) F2 :=
  fun i j => bit ((inverse (coefficientIndex c)).inverseRows[i.val]!) j.val

/-- All eight actual adjusted covectors use literal inverse matrices, with no
rank discovery program or arbitrary certificate premise. -/
theorem all_inverse_identities : ∀ c : Fin 3 → F2,
    contraction (adjusted c) * savedInverse c = 1 := by
  unfold contraction adjusted savedInverse coefficientIndex baseCovector bit weights inverse
    inverseArray makeInverse
  decide +kernel

theorem contraction_rank (c : Fin 3 → F2) : (contraction (adjusted c)).rank = 6 := by
  have hh := Matrix.rank_mul_le_left (contraction (adjusted c)) (savedInverse c)
  rw [all_inverse_identities,Matrix.rank_one,Fintype.card_fin] at hh
  have hb := Matrix.rank_le_card_width (contraction (adjusted c))
  simp only [Fintype.card_fin] at hb
  omega

theorem base_eval (w : VecOut) : outputEval baseCovector w = h w := by
  norm_num [baseCovector,bit,outputEval,h,Fin.sum_univ_succ]
  <;> ring

theorem adjusted_eval (c : Fin 3 → F2) (w : VecOut) :
    outputEval (adjusted c) w = h w + ∑ a : Fin 3,c a * evaluation a w := by
  unfold adjusted outputEval
  simp only [add_mul,Finset.sum_mul,Finset.sum_add_distrib]
  rw [Finset.sum_comm]
  rw [← base_eval]
  unfold evaluation outputEval
  congr 1
  apply Finset.sum_congr rfl
  intro a ha
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k hk
  ring

theorem double_zero : ∀ z : F2, z + z = 0 := by decide +kernel

#print axioms all_inverse_identities
#print axioms contraction_rank
#print axioms adjusted_eval
end
end TanukiP62.AlternatingMiddleOutput
