import C_6_2.crt_support_cardinality_packet.Clauses
import C_6_2.crt_support_cardinality_packet.CountBridge
import C_6_2.rank_12_lower_bound.Final

namespace TanukiC62.CRTCardinality
noncomputable section

/-- Every exact rank-eleven formula would satisfy the exact membership and cardinality clauses. -/
theorem packet_sound (alpha : Fin 11 → Fin 64) (v w : Fin 11 → Vec)
    (h : coefficientExact (PureCRT.Exclusion.family alpha) v w) :
    let indicator := fun s => dualMember (alpha s)
    (∀ s, membershipCNF (alpha s) (indicator s) = true) ∧
    positiveCountCNF indicator = true ∧ negativeCountCNF indicator = true := by
  dsimp only
  have hc := Rank12.support_counts alpha v w h
  refine ⟨fun s => (membership_exact _ _).mpr rfl, ?_, ?_⟩
  · apply (positive_exact _).mpr
    change 3 ≤ (List.ofFn (fun s => CRTCardinalityCountBridge.dualMember (alpha s))).count true
    rw [CRTCardinalityCountBridge.true_count_masks]
    exact hc.1
  · apply (negative_exact _).mpr
    change 9 ≤ (List.ofFn (fun s => CRTCardinalityCountBridge.dualMember (alpha s))).count false
    rw [CRTCardinalityCountBridge.false_count_masks]
    exact hc.2

#print axioms packet_sound
end
end TanukiC62.CRTCardinality
