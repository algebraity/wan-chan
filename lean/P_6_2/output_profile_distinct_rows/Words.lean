import P_6_2.output_profile_row_sorting.Comparator
import P_6_2.output_quotient_tail_support.Interfaces

namespace TanukiP62.DistinctOutputProfile
open BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Coeff := Fin 8 → F2

theorem unsigned_bounded : ∀ x : OutputProfileComparator.Word,
    OutputProfileComparator.unsigned x < 256 := by
  unfold OutputProfileComparator.unsigned
  decide +kernel

def decodeWord (q : Fin 256) : Coeff := fun j => value (Nat.testBit q.val j.val)
def encodeWord (c : Coeff) : Fin 256 :=
  ⟨OutputProfileComparator.unsigned (fun j => encode (c j)),unsigned_bounded _⟩
def xorWord (q r : Fin 256) : Fin 256 := ⟨Nat.xor q.val r.val,by
  change Nat.xor q.val r.val<2^8
  exact Nat.xor_lt_two_pow q.isLt r.isLt⟩

theorem decode_encode : ∀ c : Coeff, decodeWord (encodeWord c)=c := by
  unfold decodeWord encodeWord OutputProfileComparator.unsigned encode value
  decide +kernel

theorem encode_decode : ∀ q : Fin 256, encodeWord (decodeWord q)=q := by
  unfold decodeWord encodeWord OutputProfileComparator.unsigned encode value
  decide +kernel

theorem decode_zero : decodeWord 0=0 := by
  funext j
  simp [decodeWord,value]

theorem encode_injective : Function.Injective encodeWord := by
  intro c d h
  have hh := congrArg decodeWord h
  simpa only [decode_encode] using hh

theorem decode_injective : Function.Injective decodeWord := by
  intro c d h
  have hh := congrArg encodeWord h
  simpa only [encode_decode] using hh

theorem decode_xor (q r : Fin 256) : decodeWord (xorWord q r)=decodeWord q+decodeWord r := by
  funext j
  change value (Nat.testBit (q.val ^^^ r.val) j.val)=
    value (Nat.testBit q.val j.val)+value (Nat.testBit r.val j.val)
  rw [Nat.testBit_xor]
  exact xor_is_addition _ _

def positiveWord (a : Fin 255) : Fin 256 := ⟨a.val+1,by omega⟩

theorem nonzero_word_scope (c : Coeff) (hc : c≠0) : ∃ a : Fin 255, decodeWord (positiveWord a)=c := by
  have hz : encodeWord c≠0 := by
    intro h
    apply hc
    rw [← decode_encode c,h,decode_zero]
  have hval : (encodeWord c).val≠0 := by
    intro h
    apply hz
    exact Fin.ext h
  let a : Fin 255 := ⟨(encodeWord c).val-1,by have := (encodeWord c).isLt;omega⟩
  refine ⟨a,?_⟩
  have ha : positiveWord a=encodeWord c := Fin.ext (by simp only [positiveWord,a];omega)
  rw [ha,decode_encode]

theorem representative_coordinate : ∀ a : Fin 255, ∀ j : Fin 8,
    OutputQuotientSupport.representative a (⟨j.val+1,by omega⟩ : Fin 11) =
      decodeWord (positiveWord a) j := by
  unfold OutputQuotientSupport.representative OutputQuotientSupport.bitNat decodeWord positiveWord value
  decide +kernel

#print axioms decode_encode
#print axioms encode_decode
#print axioms decode_xor
#print axioms nonzero_word_scope
#print axioms representative_coordinate
end
end TanukiP62.DistinctOutputProfile
