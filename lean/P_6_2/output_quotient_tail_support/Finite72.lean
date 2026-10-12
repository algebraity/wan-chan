import P_6_2.output_quotient_tail_support.Interfaces

namespace TanukiP62.OutputQuotientSupport
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_72 : ∀ j : Fin 8,
    NatValid (⟨j.val+72,by omega⟩ : Fin 255) ∧ MaskValid (⟨j.val+72,by omega⟩ : Fin 255) := by
  decide +kernel

#print axioms finite_72
end TanukiP62.OutputQuotientSupport
