import P_6_2.output_quotient_tail_support.Data

namespace TanukiP62.OutputQuotientSupport
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem actual_record_scope : ∀ i : Fin 255,
    (bound i).coordinateWord = i.val+1 ∧ (bound i).representativeOutputWord = 2*(i.val+1) ∧
    (bound i).members.size = 8 ∧ 2 ≤ (bound i).lower ∧ (bound i).lower ≤ 6 := by
  decide +kernel

#print axioms actual_record_scope
end TanukiP62.OutputQuotientSupport
