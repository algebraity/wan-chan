import P_6_2.output_graph_branch_cover_verification.PackedPrefix
import P_6_2.output_graph_branch_cover_verification.Local

namespace TanukiP62.OutputGraphBranchCover
open BooleanField OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

/-- A prefix cell is exactly the corresponding eleven actual field bits. -/
theorem prefix_image_bit (p : Nat) (i : Fin 8) (j : Fin 11) :
    prefixImages p i j=value (Nat.testBit p (11*i.val+j.val)) := by
  change value (Nat.testBit ((p >>> (11*i.val))%2^11) j.val)=_
  rw [Nat.testBit_mod_two_pow]
  simp only [j.isLt,decide_true,Bool.true_and,Nat.testBit_shiftRight]

private theorem high_parent_zero (p shift bit : Nat) (hp : p<2^shift) (hb : shift≤bit) :
    Nat.testBit p bit=false :=
  Nat.testBit_lt_two_pow (hp.trans_le (Nat.pow_le_pow_right (by decide) hb))

theorem packed_old_image (p : Nat) (v : Word) (depth i : Fin 8) (hi : i.val<depth.val) :
    prefixImages (p ||| (v.val <<< (11*depth.val))) i=prefixImages p i := by
  funext j
  rw [prefix_image_bit,prefix_image_bit,Nat.testBit_or,Nat.testBit_shiftLeft]
  have hb : ¬11*i.val+j.val≥11*depth.val := by have := j.isLt;omega
  simp only [hb,decide_false,Bool.false_and,Bool.or_false]

theorem packed_next_image (p : Nat) (v : Word) (depth : Fin 8)
    (hp : p<2^(11*depth.val)) :
    prefixImages (p ||| (v.val <<< (11*depth.val))) depth=decode v := by
  funext j
  rw [prefix_image_bit,Nat.testBit_or,Nat.testBit_shiftLeft]
  have hb : 11*depth.val≤11*depth.val+j.val := by omega
  rw [high_parent_zero p _ _ hp hb]
  simp only [hb,decide_true,Bool.true_and,Bool.false_or,Nat.add_sub_cancel_left]
  rfl

/-- One exact packed extension and a prefix bound imply every old-image
and new-image field binding required by the postorder induction. -/
theorem packed_extension (n m : Node) (p childPrefix : Nat) (v : Word)
    (hp : p<2^(11*n.depth.val))
    (hn : n.images=prefixImages p) (hm : m.images=prefixImages childPrefix)
    (hc : childPrefix=p ||| (v.val <<< (11*n.depth.val)))
    (hd : m.depth.val=n.depth.val+1) : ChildBinding n m (decode v) := by
  constructor
  · exact hd
  · intro i hi
    rw [hn,hm,hc]
    exact packed_old_image p v n.depth i hi
  · rw [hm,hc]
    exact packed_next_image p v n.depth hp

#print axioms prefix_image_bit
#print axioms packed_old_image
#print axioms packed_next_image
#print axioms packed_extension
end
end TanukiP62.OutputGraphBranchCover
