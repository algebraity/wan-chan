import P_6_3.encoding_semantics.Circuit
import P_6_3.projective_factor_normalization.Packet
import Mathlib.Logic.Equiv.Fintype

open scoped BigOperators
namespace TanukiP63.FourEvaluation
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Rows := Fin 14 → VecIn
abbrev Outputs := Fin 14 → VecOut

def selected : Fin 4 → VecIn := ![
  ![1,0,0,0,0,0], ![0,0,0,0,0,1], ![1,1,1,1,1,1], ![2,1,2,1,2,1]]

def weights : Fin 4 → VecOut := ![
  ![1,0,0,0,0,0,0,0,0,0,0], ![0,0,0,0,0,0,0,0,0,0,1],
  ![1,1,1,1,1,1,1,1,1,1,1], ![1,2,1,2,1,2,1,2,1,2,1]]

def evaluation (a : Fin 4) (c : VecOut) : F3 := outputEval (weights a) c

def product (a : Fin 4) (i j : Fin 6) : F3 := selected a i*selected a j

def slot (a : Fin 4) : Fin 14 := a.castLE (by decide)

theorem tensor_contraction (h : VecOut) (i j : Fin 6) :
    (∑ k : Fin 11,h k*tensor i j k)=h ⟨i.val+j.val,by omega⟩ := by
  let q : Fin 11 := ⟨i.val+j.val,by omega⟩
  have hiff : ∀ k : Fin 11, i.val+j.val=k.val ↔ k=q := by
    intro k
    constructor
    · intro hk
      apply Fin.ext
      exact hk.symm
    · intro hk
      subst k
      rfl
  simp only [tensor,mul_ite,mul_one,mul_zero,hiff,Finset.sum_ite_eq',Finset.mem_univ,ite_true]
  rfl

theorem product_contraction : ∀ (a : Fin 4) (i j : Fin 6),
    (∑ k : Fin 11, weights a k*tensor i j k)=product a i j := by
  intro a i j
  rw [tensor_contraction]
  revert a i j
  unfold weights product selected
  decide +kernel

/-- Direct finite-field independence, specialized to the ordered prefix needed
by the four explicit exchanges. No basis-extension axiom or rank premise. -/
theorem no_previous_combination : ∀ (a : Fin 4) (c : Fin 4 → F3),
    (∀ i j : Fin 6, product a i j = ∑ b : Fin 4,
      if b.val<a.val then c b*product b i j else 0) → False := by
  intro a c h
  fin_cases a
  · have hh := h 0 0
    norm_num [product,selected,Fin.sum_univ_succ] at hh
  · have hh := h 5 5
    norm_num [product,selected,Fin.sum_univ_succ] at hh
  · have hh := h 0 1
    norm_num [product,selected,Fin.sum_univ_succ] at hh
  · have h1 := h 0 1
    have h2 := h 0 2
    norm_num [product,selected,Fin.sum_univ_succ] at h1 h2
    have hh : (2 : F3)=1 := h1.trans h2.symm
    exact (by decide : (2 : F3)≠1) hh

theorem evaluation_add (a : Fin 4) (x y : VecOut) :
    evaluation a (x+y)=evaluation a x+evaluation a y := by
  simp only [evaluation,outputEval,Pi.add_apply,mul_add,Finset.sum_add_distrib]

theorem evaluation_sub (a : Fin 4) (x y : VecOut) :
    evaluation a (x-y)=evaluation a x-evaluation a y := by
  simp only [evaluation,outputEval,Pi.sub_apply,mul_sub,Finset.sum_sub_distrib]

theorem evaluation_scale (a : Fin 4) (t : F3) (x : VecOut) :
    evaluation a (fun k => t*x k)=t*evaluation a x := by
  unfold evaluation outputEval
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  ring

theorem formula_contraction (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (a : Fin 4) (i j : Fin 6) :
    (∑ s : Fin 14, u s i*v s j*evaluation a (w s))=product a i j := by
  unfold coefficientExact at he
  simp only [evaluation,outputEval,Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ = ∑ k : Fin 11, weights a k*(∑ s : Fin 14,u s i*v s j*w s k) := by
      apply Finset.sum_congr rfl
      intro k _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro s _
      ring
    _ = _ := by simp_rw [he];exact product_contraction a i j

/-- Replace the selected product and subtract its old evaluation coefficient
from all remaining output rows. The two input arrays remain independent. -/
def exchangeInputs (u : Rows) (a : Fin 4) (p : Fin 14) : Rows :=
  fun s => if s=p then selected a else u s

def exchangeOutputs (w : Outputs) (a : Fin 4) (p : Fin 14) : Outputs :=
  fun s k => if s=p then (evaluation a (w p))⁻¹*w p k else
    w s k-evaluation a (w s)*(evaluation a (w p))⁻¹*w p k

theorem exchange_exact (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (a : Fin 4) (p : Fin 14) (hp : evaluation a (w p)≠0) :
    coefficientExact (exchangeInputs u a p) (exchangeInputs v a p) (exchangeOutputs w a p) := by
  intro i j k
  let t : F3 := (evaluation a (w p))⁻¹*w p k
  have hterm : ∀ s : Fin 14,
      exchangeInputs u a p s i*exchangeInputs v a p s j*exchangeOutputs w a p s k =
        u s i*v s j*w s k - (u s i*v s j*evaluation a (w s))*t +
          (if s=p then product a i j*t else 0) := by
    intro s
    by_cases hs : s=p
    · subst s
      simp only [exchangeInputs,exchangeOutputs,ite_true,product]
      have hd : evaluation a (w p)*(evaluation a (w p))⁻¹=1 := mul_inv_cancel₀ hp
      dsimp [t]
      calc
        _ = selected a i*selected a j*((evaluation a (w p))⁻¹*w p k) := rfl
        _ = _ := by
          rw [show (u p i*v p j*evaluation a (w p))*((evaluation a (w p))⁻¹*w p k)=
            (u p i*v p j)*(evaluation a (w p)*(evaluation a (w p))⁻¹)*w p k by ring,hd]
          ring
    · simp only [exchangeInputs,exchangeOutputs,ite_eq_right hs]
      dsimp [t]
      ring
  simp_rw [hterm]
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.sum_mul,
    formula_contraction u v w he a i j]
  simp only [Finset.sum_ite_eq',Finset.mem_univ,ite_true]
  rw [he]
  ring

theorem exchange_evaluation (w : Outputs) (a b : Fin 4) (p s : Fin 14) :
    evaluation b (exchangeOutputs w a p s) =
      if s=p then (evaluation a (w p))⁻¹*evaluation b (w p) else
        evaluation b (w s)-evaluation a (w s)*(evaluation a (w p))⁻¹*evaluation b (w p) := by
  change evaluation b (fun k => if s=p then (evaluation a (w p))⁻¹*w p k else
    w s k-evaluation a (w s)*(evaluation a (w p))⁻¹*w p k)=_
  by_cases hs : s=p
  · subst s
    simp only [ite_true]
    exact evaluation_scale _ _ _
  · simp only [ite_eq_right hs]
    change evaluation b (w s-(fun k => (evaluation a (w s)*(evaluation a (w p))⁻¹)*w p k))=_
    rw [evaluation_sub,evaluation_scale]

theorem exchange_unit_evaluation (w : Outputs) (a : Fin 4) (p : Fin 14)
    (hp : evaluation a (w p)≠0) :
    ∀ s, evaluation a (exchangeOutputs w a p s)=if s=p then 1 else 0 := by
  intro s
  rw [exchange_evaluation]
  by_cases hs : s=p
  · simp only [hs,ite_true,inv_mul_cancel₀ hp]
  · simp only [ite_eq_right hs]
    rw [mul_assoc,inv_mul_cancel₀ hp,mul_one,sub_self]

theorem exchange_preserves_zero_evaluation (w : Outputs) (a b : Fin 4) (p : Fin 14)
    (hp : evaluation b (w p)=0) :
    ∀ s, evaluation b (exchangeOutputs w a p s)=evaluation b (w s) := by
  intro s
  rw [exchange_evaluation]
  by_cases hs : s=p
  · simp only [hs,ite_true,hp,mul_zero]
  · simp only [ite_eq_right hs,hp,mul_zero,sub_zero]

#print axioms product_contraction
#print axioms no_previous_combination
#print axioms formula_contraction
#print axioms exchange_exact
#print axioms exchange_evaluation
#print axioms exchange_unit_evaluation
#print axioms exchange_preserves_zero_evaluation
end
end TanukiP63.FourEvaluation
