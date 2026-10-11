import C_6_2.pure_crt_factor_constraints.WeightedCode

open scoped BigOperators

namespace TanukiC62.PureCRT.CodeBridge

noncomputable section

set_option maxHeartbeats 0

/-- The active-term cardinality is the integer sum of its truth indicators. -/
theorem card_as_sum {r : Nat} (p : Fin r → Prop) [DecidablePred p] :
    Fintype.card {s : Fin r // p s} = ∑ s : Fin r, if p s then 1 else 0 := by
  rw [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]

/-- Removing one inactive term leaves precisely ten active-term indicators. -/
theorem inactive_count (p : Fin 11 → Prop) [DecidablePred p]
    (s : Fin 11) (hs : ¬ p s) :
    Fintype.card {t : Fin 11 // p t} =
      ∑ i : Fin 10, if p (s.succAbove i) then 1 else 0 := by
  rw [card_as_sum, Fin.sum_univ_succAbove _ s]
  simp [hs]

theorem dot_indicator : ∀ a b : Fin 16,
    (if WeightedCode.dot a b = 1 then 1 else 0) = WeightedCode.dot a b := by decide

/-- A list made from exactly n columns has the expected finite-sum weight. -/
theorem weight_ofFn {n : Nat} (f : Fin n → Fin 16) (a : Fin 16) :
    WeightedCode.weight (List.ofFn f) a = ∑ i : Fin n, WeightedCode.dot a (f i) := by
  simp [WeightedCode.weight, List.map_ofFn, List.sum_ofFn, Function.comp_def]

#print axioms inactive_count
#print axioms weight_ofFn

end

end TanukiC62.PureCRT.CodeBridge
