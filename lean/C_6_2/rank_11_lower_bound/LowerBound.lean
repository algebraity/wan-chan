import C_6_2.pure_crt_factor_constraints.Certificate
import C_6_2.pure_crt_factor_constraints.MaskTools

open scoped BigOperators

namespace TanukiC62.Lower11

open PureCRT.Certificate PureCRT.Interface PureCRT.MaskTools

noncomputable section
set_option maxHeartbeats 0

/-- Every ordinary multiplication formula has at least eleven terms. -/
theorem no_at_most_ten_formula {r : Nat} (hr : r ≤ 10) (u v w : Fin r → Vec)
    (h : coefficientExact u v w) : False := by
  let c : Fin 46 := 0
  let columns : Fin r → Fin 16 := fun s => column c (chooseMask (u s))
  apply PureCRT.WeightedCode.no_ten_column_code (patterns c) (List.ofFn columns)
    (by simpa using hr)
  intro a
  have hbound := Contraction.contraction_rank_bound u v w h (embedded c a)
  have hcount : Fintype.card {s : Fin r // linearEval (u s) (embedded c a) = 1} =
      PureCRT.WeightedCode.weight (List.ofFn columns) a := by
    rw [PureCRT.CodeBridge.card_as_sum, PureCRT.CodeBridge.weight_ofFn]
    apply Finset.sum_congr rfl
    intro s _
    have he := active_iff_dot c (chooseMask (u s)) a
    rw [chooseMask_correct] at he
    simp only [he]
    exact PureCRT.CodeBridge.dot_indicator _ _
  calc
    PureCRT.WeightedCode.rho (patterns c) a = lower c a := (lower_pattern c a).symm
    _ ≤ (Contraction.matrix (embedded c a)).rank := lower_rank c a
    _ ≤ Fintype.card {s : Fin r // linearEval (u s) (embedded c a) = 1} := hbound
    _ = PureCRT.WeightedCode.weight (List.ofFn columns) a := hcount

theorem at_least_eleven {r : Nat} (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    11 ≤ r := by
  by_contra hn
  have hr : r ≤ 10 := by omega
  exact no_at_most_ten_formula hr u v w h

#print axioms no_at_most_ten_formula
#print axioms at_least_eleven

end

end TanukiC62.Lower11
