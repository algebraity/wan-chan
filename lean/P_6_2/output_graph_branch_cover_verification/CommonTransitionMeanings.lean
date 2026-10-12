import P_6_2.output_graph_branch_cover_verification.CacheSteps
import P_6_2.output_graph_branch_cover_verification.CommonBaseAccepted
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
open OutputGraphSymmetry BitMasks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem checked_projected_transition (e : MaskSystem) (parent child a : Nat)
    (ha : a<256)
    (hc : e.spans child=e.spans parent ||| translate (maskWord a) (e.spans parent))
    (v : Word) (hv : v.val/8=a) : SpanTransition e parent child v := by
  intro q
  rw [hc,mem_or]
  have hq : q.val<2048 := by have := q.isLt;omega
  have ht:=translate_mem (maskWord a) (⟨q.val,hq⟩ : Fin 2048) (e.spans parent)
  rw [ht]
  change (mem (e.spans parent) q.val ∨ mem (e.spans parent) (q.val ^^^ (a%2048))) ↔
    (mem (e.spans parent) q.val ∨ mem (e.spans parent) (q.val ^^^ (v.val/8)))
  rw [hv,Nat.mod_eq_of_lt (by omega : a<2048)]

#print axioms checked_projected_transition
end
end TanukiP62.OutputGraphBranchCover.CommonMasks
