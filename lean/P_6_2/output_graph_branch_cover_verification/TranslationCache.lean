import P_6_2.output_graph_branch_cover_verification.BitMasks
namespace TanukiP62.OutputGraphBranchCover.BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem high_bounds : ∀ a : Fin 2048,a.val.log2<11 := by decide +kernel

def highBit (a : Fin 2048) : Fin 11 := ⟨a.val.log2,high_bounds a⟩
def parent (a : Fin 2048) : Fin 2048 :=
  ⟨a.val ^^^ 2^(highBit a).val,by
    change a.val ^^^ 2^(highBit a).val<2^11
    exact Nat.xor_lt_two_pow a.isLt (delta_bound (highBit a))⟩

theorem parent_facts : ∀ a : Fin 2048,a.val≠0 →
    (parent a).val<a.val ∧ a.val=((parent a).val ^^^ 2^(highBit a).val) := by
  decide +kernel

def TranslationValid (m : Nat) (table : Fin 2048 → Nat) : Prop :=
  table 0=m ∧ ∀ a : Fin 2048,a.val≠0 → table a=toggle (highBit a) (table (parent a))

theorem translation_valid_bit (m : Nat) (table : Fin 2048 → Nat)
    (ht : TranslationValid m table) (a v : Fin 2048) :
    (table a).testBit v.val=m.testBit (v.val ^^^ a.val) := by
  have hall : ∀ k : Nat,∀ hk : k<2048,∀ v : Fin 2048,
      (table ⟨k,hk⟩).testBit v.val=m.testBit (v.val ^^^ k) := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hk v
      let a : Fin 2048 := ⟨k,hk⟩
      by_cases hz : k=0
      · subst k
        have he : (⟨0,hk⟩ : Fin 2048)=0 := Fin.ext rfl
        rw [he,ht.1,Nat.xor_zero]
      · have ha : a.val≠0 := hz
        obtain ⟨hp,he⟩ := parent_facts a ha
        change (table a).testBit v.val=_
        rw [ht.2 a ha,toggle_bit]
        let u : Fin 2048 := ⟨v.val ^^^ 2^(highBit a).val,by
          change v.val ^^^ 2^(highBit a).val<2^11
          exact Nat.xor_lt_two_pow v.isLt (delta_bound (highBit a))⟩
        have hh := ih (parent a).val hp (parent a).isLt u
        change (table (parent a)).testBit u.val=_
        rw [hh]
        change m.testBit ((v.val ^^^ 2^(highBit a).val) ^^^ (parent a).val)=_
        rw [Nat.xor_assoc,Nat.xor_comm (2^(highBit a).val),← he]
  exact hall a.val a.isLt v

theorem translation_valid_mem (m : Nat) (table : Fin 2048 → Nat)
    (ht : TranslationValid m table) (a v : Fin 2048) :
    mem (table a) v.val ↔ mem m (v.val ^^^ a.val) := by
  simp only [mem,translation_valid_bit m table ht a v]

#print axioms parent_facts
#print axioms translation_valid_bit
end TanukiP62.OutputGraphBranchCover.BitMasks
