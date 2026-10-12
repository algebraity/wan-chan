import P_6_2.compact_complete_prefix_conditional_output_support.Interfaces
namespace TanukiP62.CompactPrefixConditional
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_624 : ∀ j : Fin 11,
    CoverValid (newScope (⟨j.val+624,by omega⟩ : Fin 635)) ∧
    ScopeValid (newScope (⟨j.val+624,by omega⟩ : Fin 635)) ∧
    2≤arity (newScope (⟨j.val+624,by omega⟩ : Fin 635)) := by
  decide +kernel
#print axioms finite_624
end TanukiP62.CompactPrefixConditional
