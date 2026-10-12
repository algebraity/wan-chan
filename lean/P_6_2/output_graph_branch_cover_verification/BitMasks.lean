import P_6_2.output_graph_branch_cover_verification.BitMaskData
namespace TanukiP62.OutputGraphBranchCover.BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def mem (m v : Nat) : Prop := m.testBit v=true

theorem mem_and (m n v : Nat) : mem (m &&& n) v ↔ mem m v ∧ mem n v := by
  simp [mem]

theorem mem_or (m n v : Nat) : mem (m ||| n) v ↔ mem m v ∨ mem n v := by
  simp [mem]

theorem inclusion (s k : Nat) (h : s &&& k=s) (v : Nat) (hv : mem s v) : mem k v := by
  have he := congrArg (fun m : Nat => m.testBit v) h
  simp [mem] at hv ⊢
  simp [hv] at he
  exact he

theorem toggle_bit (k : Fin 11) (m : Nat) (v : Fin 2048) :
    (toggle k m).testBit v.val=m.testBit (v.val ^^^ 2^k.val) := by
  have hf := index_facts k v
  unfold toggle
  simp only [Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_and,Nat.testBit_shiftRight]
  cases hb : v.val.testBit k.val
  · simp only [hb,Bool.false_eq_true,ite_false] at hf
    obtain ⟨hl,hm,hi⟩ := hf
    by_cases hd : 2^k.val≤v.val
    · simp [hd,hl hd,hm,hi,Nat.add_comm]
    · simp [hd,hm,hi,Nat.add_comm]
  · simp only [hb,ite_true] at hf
    obtain ⟨hd,hl,hm,hi⟩ := hf
    simp [hd,hl,hm,hi]

def bitIndices (a : Fin 2048) : List (Fin 11) :=
  (List.finRange 11).filter (fun k => a.val.testBit k.val)
def bitSum : List (Fin 11) → Nat
  | [] => 0
  | k::ks => 2^k.val ^^^ bitSum ks

theorem bit_sum_exact : ∀ a : Fin 2048,bitSum (bitIndices a)=a.val := by decide +kernel

def translateSteps : List (Fin 11) → Nat → Nat
  | [],m => m
  | k::ks,m => toggle k (translateSteps ks m)

theorem steps_bit (ks : List (Fin 11)) (m : Nat) (v : Fin 2048) :
    (translateSteps ks m).testBit v.val=m.testBit (v.val ^^^ bitSum ks) := by
  induction ks generalizing v with
  | nil => simp [translateSteps,bitSum]
  | cons k ks ih =>
    rw [translateSteps,toggle_bit]
    let u : Fin 2048 := ⟨v.val ^^^ 2^k.val,by change v.val ^^^ 2^k.val<2^11;exact Nat.xor_lt_two_pow v.isLt (delta_bound k)⟩
    have hh := ih u
    change (translateSteps ks m).testBit u.val=_
    rw [hh]
    simp only [u,bitSum,Nat.xor_assoc]

def translate (a : Fin 2048) (m : Nat) : Nat := translateSteps (bitIndices a) m

theorem translate_bit (a v : Fin 2048) (m : Nat) :
    (translate a m).testBit v.val=m.testBit (v.val ^^^ a.val) := by
  rw [translate,steps_bit,bit_sum_exact]

theorem translate_mem (a v : Fin 2048) (m : Nat) :
    mem (translate a m) v.val ↔ mem m (v.val ^^^ a.val) := by
  simp only [mem,translate_bit]


#print axioms translate_bit
#print axioms inclusion
end TanukiP62.OutputGraphBranchCover.BitMasks
