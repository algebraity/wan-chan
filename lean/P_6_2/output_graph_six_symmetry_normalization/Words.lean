import P_6_2.output_profile_distinct_rows.Words

open scoped BigOperators
namespace TanukiP62.OutputGraphSymmetry
open BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Packed := Fin 11 → F2
abbrev Word := Fin 2048

def unsigned (x : Fin 11 → Bool) : Nat := ∑ i : Fin 11,(if x i then 1 else 0)*2^i.val

def decode (v : Word) : Packed := fun i => value (Nat.testBit v.val i.val)
def encode (x : Packed) : Word := ⟨unsigned (fun i => BooleanField.encode (x i))%2048,Nat.mod_lt _ (by decide)⟩

theorem decode_encode : ∀ x : Packed,decode (encode x)=x := by
  unfold decode encode unsigned BooleanField.encode value
  decide +kernel

theorem encode_decode : ∀ v : Word,encode (decode v)=v := by
  unfold decode encode unsigned BooleanField.encode value
  decide +kernel

def wordEquiv : Word ≃ Packed where
  toFun := decode
  invFun := encode
  left_inv := encode_decode
  right_inv := decode_encode

def xor (v w : Word) : Word := ⟨v.val ^^^ w.val,by
  change v.val ^^^ w.val<2^11
  exact Nat.xor_lt_two_pow v.isLt w.isLt⟩

theorem decode_xor (v w : Word) : decode (xor v w)=decode v+decode w := by
  funext i
  change value (Nat.testBit (v.val ^^^ w.val) i.val)=_
  rw [Nat.testBit_xor]
  exact xor_is_addition _ _

#print axioms decode_encode
#print axioms encode_decode
#print axioms decode_xor
end
end TanukiP62.OutputGraphSymmetry
