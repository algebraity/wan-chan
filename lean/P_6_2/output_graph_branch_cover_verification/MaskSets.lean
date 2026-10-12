import P_6_2.output_graph_branch_cover_verification.FiberMasks
namespace TanukiP62.OutputGraphBranchCover.MaskSets
open BitMasks FiberMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000
def fullMask : Nat := 2^2048-1

theorem full_mem (v : Fin 2048) : mem fullMask v.val := by
  change (2^2048-1).testBit v.val=true
  rw [Nat.testBit_two_pow_sub_one]
  simp only [v.isLt,decide_true]

theorem complement_mem (m : Nat) (v : Fin 2048) :
    mem (fullMask ^^^ m) v.val ↔ ¬mem m v.val := by
  have h : fullMask.testBit v.val=true := full_mem v
  simp only [mem,Nat.testBit_xor,h]
  cases m.testBit v.val <;> simp

theorem fold_and_mem (xs : List Nat) (a v : Nat) :
    mem (xs.foldl Nat.land a) v ↔ mem a v ∧ ∀ x ∈ xs,mem x v := by
  induction xs generalizing a with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons,ih]
    change (mem (a &&& x) v ∧ ∀ y ∈ xs,mem y v) ↔ _
    rw [mem_and]
    constructor
    · rintro ⟨⟨ha,hx⟩,hxs⟩
      refine ⟨ha,?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with he|hy
      · subst y;exact hx
      · exact hxs y hy
    · rintro ⟨ha,hs⟩
      exact ⟨⟨ha,hs x (by simp)⟩,by intro y hy;exact hs y (by simp [hy])⟩

def childMask (candidates : List Nat) : Nat := (candidates.map (fun c => 2^c)).foldl Nat.lor 0

theorem child_mem (candidates : List Nat) (v : Nat) :
    mem (childMask candidates) v ↔ v ∈ candidates := by
  unfold childMask
  rw [fold_or_mem]
  simp only [mem,Nat.zero_testBit,Bool.false_eq_true,false_or]
  constructor
  · rintro ⟨x,hx,hm⟩
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hx
    have he : c=v := by simpa only [Nat.testBit_two_pow,decide_eq_true_eq] using hm
    rw [← he]
    exact hc
  · intro hv
    exact ⟨2^v,List.mem_map.mpr ⟨v,hv,rfl⟩,Nat.testBit_two_pow_self⟩


#print axioms complement_mem
#print axioms fold_and_mem
#print axioms child_mem
end TanukiP62.OutputGraphBranchCover.MaskSets
