import P_6_3.four_evaluation_product_normalization.Shape

namespace TanukiP63.FourEvaluation
noncomputable section
set_option maxHeartbeats 0

def evenMiddle (c : VecOut) : F3 := c 2+c 4+c 6+c 8
def oddMiddle (c : VecOut) : F3 := c 1+c 3+c 5+c 7+c 9

def constantTarget (s : Fin 14) : Fin 3 := if s=0 then 1 else 0
def leadingTarget (s : Fin 14) : Fin 3 := if s=1 then 1 else 0
def evenTarget (s : Fin 14) : Fin 3 := if s.val<4 then 2 else 0
def oddTarget (s : Fin 14) : Fin 3 := if s=2 then 2 else if s=3 then 1 else 0

theorem evaluation_constant (c : VecOut) : evaluation 0 c=c 0 := by
  simp [evaluation,outputEval,weights,Fin.sum_univ_succ]

theorem evaluation_leading (c : VecOut) : evaluation 1 c=c 10 := by
  simp [evaluation,outputEval,weights,Fin.sum_univ_succ]

theorem evaluation_one (c : VecOut) : evaluation 2 c=c 0+evenMiddle c+oddMiddle c+c 10 := by
  simp only [evaluation,outputEval,weights,Fin.sum_univ_succ]
  simp
  unfold evenMiddle oddMiddle
  ring

theorem evaluation_two (c : VecOut) : evaluation 3 c=c 0+evenMiddle c+2*oddMiddle c+c 10 := by
  simp only [evaluation,outputEval,weights,Fin.sum_univ_succ]
  simp
  unfold evenMiddle oddMiddle
  ring

theorem middle_even_from_evaluations (c : VecOut) :
    evenMiddle c=2*(evaluation 2 c+evaluation 3 c)-c 0-c 10 := by
  have hthree : (3 : F3)=0 := by decide
  have hfour : (2 : F3)*2=1 := by decide
  have hsum : evaluation 2 c+evaluation 3 c=2*(c 0+evenMiddle c+c 10) := by
    rw [evaluation_one,evaluation_two]
    calc
      _ = 2*(c 0+evenMiddle c+c 10)+(3 : F3)*oddMiddle c := by ring
      _ = _ := by rw [hthree];ring
  rw [hsum,← mul_assoc,hfour]
  ring

theorem middle_odd_from_evaluations (c : VecOut) :
    oddMiddle c=2*(evaluation 2 c-evaluation 3 c) := by
  have hm : (-1 : F3)=2 := by decide
  have hfour : (2 : F3)*2=1 := by decide
  have hdiff : evaluation 2 c-evaluation 3 c=2*oddMiddle c := by
    rw [evaluation_one,evaluation_two]
    calc
      _ = (-1 : F3)*oddMiddle c := by ring
      _ = _ := by rw [hm]
  rw [hdiff,← mul_assoc,hfour,one_mul]

theorem shape_output_values (u v : Rows) (w : Outputs) (hs : Shape u v w) :
    ∀ s : Fin 14,
      w s 0=((constantTarget s).val : F3) ∧ w s 10=((leadingTarget s).val : F3) ∧
      evenMiddle (w s)=((evenTarget s).val : F3) ∧ oddMiddle (w s)=((oddTarget s).val : F3) := by
  intro s
  have hc : w s 0=((constantTarget s).val : F3) := by
    have hh := hs.2.2 0 s
    rw [evaluation_constant] at hh
    by_cases ht : s=0
    · simpa [slot,constantTarget,ht] using hh
    · simpa [slot,constantTarget,ht] using hh
  have hl : w s 10=((leadingTarget s).val : F3) := by
    have hh := hs.2.2 1 s
    rw [evaluation_leading] at hh
    by_cases ht : s=1
    · simpa [slot,leadingTarget,ht] using hh
    · simpa [slot,leadingTarget,ht] using hh
  refine ⟨hc,hl,?_,?_⟩
  · rw [middle_even_from_evaluations,hs.2.2 2 s,hs.2.2 3 s,hc,hl]
    unfold slot constantTarget leadingTarget evenTarget
    fin_cases s <;> decide +kernel
  · rw [middle_odd_from_evaluations,hs.2.2 2 s,hs.2.2 3 s]
    unfold slot oddTarget
    fin_cases s <;> decide +kernel

#print axioms middle_even_from_evaluations
#print axioms middle_odd_from_evaluations
#print axioms shape_output_values
end
end TanukiP63.FourEvaluation
