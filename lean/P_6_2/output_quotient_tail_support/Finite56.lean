import P_6_2.output_quotient_tail_support.Interfaces

namespace TanukiP62.OutputQuotientSupport
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_56 : ∀ j : Fin 8,
    NatValid (⟨j.val+56,by omega⟩ : Fin 255) ∧ MaskValid (⟨j.val+56,by omega⟩ : Fin 255) := by
  decide +kernel

#print axioms finite_56
end TanukiP62.OutputQuotientSupport
