import P_6_2.complete_prefix_conditional_output_support.Interfaces

namespace TanukiP62.CompletePrefixConditional
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_2016 : ∀ j : Fin 24,
    NatValid (⟨j.val+2016,by omega⟩ : Fin 2040) ∧
    MaskValid (⟨j.val+2016,by omega⟩ : Fin 2040) ∧
    ScopeValid (⟨j.val+2016,by omega⟩ : Fin 2040) := by
  decide +kernel

#print axioms finite_2016
end TanukiP62.CompletePrefixConditional
