import P_6_2.output_quotient_tail_support.Interfaces

namespace TanukiP62.OutputQuotientSupport
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_248 : ∀ j : Fin 7,
    NatValid (⟨j.val+248,by omega⟩ : Fin 255) ∧ MaskValid (⟨j.val+248,by omega⟩ : Fin 255) := by
  decide +kernel

#print axioms finite_248
end TanukiP62.OutputQuotientSupport
