import P_6_2.complete_prefix_conditional_output_support.Interfaces

namespace TanukiP62.CompletePrefixConditional
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_1824 : ∀ j : Fin 32,
    NatValid (⟨j.val+1824,by omega⟩ : Fin 2040) ∧
    MaskValid (⟨j.val+1824,by omega⟩ : Fin 2040) ∧
    ScopeValid (⟨j.val+1824,by omega⟩ : Fin 2040) := by
  decide +kernel

#print axioms finite_1824
end TanukiP62.CompletePrefixConditional
