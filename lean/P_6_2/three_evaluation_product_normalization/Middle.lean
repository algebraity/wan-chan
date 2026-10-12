import P_6_2.three_evaluation_product_normalization.Shape

namespace TanukiP62.ThreeEvaluation
open BooleanField
noncomputable section
set_option maxHeartbeats 0

def middle (c : VecOut) : F2 := c 1+c 2+c 3+c 4+c 5+c 6+c 7+c 8+c 9
def constantTarget (s : Fin 16) : Bool := decide (s = 0)
def leadingTarget (s : Fin 16) : Bool := decide (s = 1)
def middleTarget (s : Fin 16) : Bool := decide (s.val < 3)

theorem evaluation_constant (c : VecOut) : evaluation 0 c = c 0 := by
  simp [evaluation,outputEval,weights,Fin.sum_univ_succ]

theorem evaluation_leading (c : VecOut) : evaluation 1 c = c 10 := by
  simp [evaluation,outputEval,weights,Fin.sum_univ_succ]

theorem evaluation_one (c : VecOut) : evaluation 2 c = c 0 + middle c + c 10 := by
  simp only [evaluation,outputEval,weights,Fin.sum_univ_succ]
  simp
  unfold middle
  ring

theorem middle_from_evaluations (c : VecOut) :
    middle c = evaluation 2 c - c 0 - c 10 := by
  rw [evaluation_one]
  ring

theorem shape_output_values (u v : Rows) (w : Outputs) (hs : Shape u v w) :
    ∀ s : Fin 16, w s 0 = value (constantTarget s) ∧
      w s 10 = value (leadingTarget s) ∧ middle (w s) = value (middleTarget s) := by
  intro s
  have hc : w s 0 = value (constantTarget s) := by
    have hh := hs.2.2 0 s
    rw [evaluation_constant] at hh
    by_cases ht : s = 0 <;> simpa [slot,constantTarget,value,ht] using hh
  have hl : w s 10 = value (leadingTarget s) := by
    have hh := hs.2.2 1 s
    rw [evaluation_leading] at hh
    by_cases ht : s = 1 <;> simpa [slot,leadingTarget,value,ht] using hh
  refine ⟨hc,hl,?_⟩
  rw [middle_from_evaluations,hs.2.2 2 s,hc,hl]
  unfold slot constantTarget leadingTarget middleTarget value
  fin_cases s <;> decide +kernel

#print axioms evaluation_one
#print axioms middle_from_evaluations
#print axioms shape_output_values
end
end TanukiP62.ThreeEvaluation
