import P_6_2.all_prefix_conditional_output_support.Interfaces

namespace TanukiP62.AllPrefixConditionalOutput
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_152 : ∀ j : Fin 8,
    NatValid (⟨j.val+152,by omega⟩ : Fin 342) ∧
    MaskValid (⟨j.val+152,by omega⟩ : Fin 342) ∧
    CoverValid (⟨j.val+152,by omega⟩ : Fin 342) ∧
    ScopeValid (⟨j.val+152,by omega⟩ : Fin 342) := by
  decide +kernel

#print axioms finite_152
end TanukiP62.AllPrefixConditionalOutput
