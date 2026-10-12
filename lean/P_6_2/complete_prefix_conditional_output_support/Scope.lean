import P_6_2.complete_prefix_conditional_output_support.Finite

namespace TanukiP62.CompletePrefixConditional
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Every nonzero actual quotient covector and all eight complete prefix
bit patterns occur in the literal certificate, with their exact labels. -/
theorem complete_record_domain (q : Fin 255) (t : Fin 8) :
    ∃ i : Fin 2040,label i=q ∧ (record i).coordinateWord=q.val+1 ∧
      (record i).prefixEvaluationWord=t.val ∧ NatValid i ∧ MaskValid i ∧ ScopeValid i := by
  let i : Fin 2040 := ⟨8*q.val+t.val,by omega⟩
  have hs := (all_certificates i).2.2
  have hq : (record i).coordinateWord=q.val+1 := by
    have h := hs.1
    change (record i).coordinateWord=(8*q.val+t.val)/8+1 at h
    omega
  have ht : (record i).prefixEvaluationWord=t.val := by
    have h := hs.2.1
    change (record i).prefixEvaluationWord=(8*q.val+t.val)%8 at h
    omega
  refine ⟨i,?_,hq,ht,(all_certificates i).1,(all_certificates i).2.1,hs⟩
  apply Fin.ext
  simp only [label,hq,Nat.add_sub_cancel,Nat.mod_eq_of_lt q.isLt]

#print axioms complete_record_domain
end TanukiP62.CompletePrefixConditional
