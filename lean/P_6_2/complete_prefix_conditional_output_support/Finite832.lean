import P_6_2.complete_prefix_conditional_output_support.Interfaces

namespace TanukiP62.CompletePrefixConditional
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_832 : ∀ j : Fin 32,
    NatValid (⟨j.val+832,by omega⟩ : Fin 2040) ∧
    MaskValid (⟨j.val+832,by omega⟩ : Fin 2040) ∧
    ScopeValid (⟨j.val+832,by omega⟩ : Fin 2040) := by
  decide +kernel

#print axioms finite_832
end TanukiP62.CompletePrefixConditional
