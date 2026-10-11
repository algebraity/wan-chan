import T_6_2.all_nonzero_contraction_weights.Minors
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiT62.AllContractionWeights
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

theorem first_weights {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (m : Fin 63) : width m ≤ Fintype.card {s : Fin r //
      linearEval (u s) (mask (inputMask m)) = 1} :=
  (rank_lower m).trans (Contraction.contraction_rank_bound u v w he _)

theorem second_weights {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (m : Fin 63) : width m ≤ Fintype.card {s : Fin r //
      linearEval (v s) (mask (inputMask m)) = 1} :=
  first_weights v u w (MonomialWeights.swap_inputs u v w he) m

theorem reversal_eval (m : Fin 63) (a : Vec) :
    linearEval (fun i => a (MonomialWeights.rev i)) (mask (inputMask (reversed m))) =
      linearEval a (mask (inputMask m)) := by
  simp only [linearEval,reversal_coordinates]
  let e : Equiv.Perm (Fin 6) :=
    ⟨MonomialWeights.rev,MonomialWeights.rev,MonomialWeights.rev_involution,MonomialWeights.rev_involution⟩
  exact Equiv.sum_comp e (fun i => a i * mask (inputMask m) i)

theorem output_weights {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (m : Fin 63) : (highest m).val+1 ≤ Fintype.card {s : Fin r //
      linearEval (w s) (mask (inputMask m)) = 1} := by
  have hh := first_weights _ _ _ (MonomialWeights.coefficient_flip u v w he) (reversed m)
  simp only [reversal_eval,reversal_width] at hh
  exact hh

#print axioms first_weights
#print axioms second_weights
#print axioms reversal_eval
#print axioms output_weights
end
end TanukiT62.AllContractionWeights
