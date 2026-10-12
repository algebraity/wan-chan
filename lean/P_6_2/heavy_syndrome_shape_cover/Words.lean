import P_6_2.thirteen_syndrome_normalization.Model

open scoped BigOperators
namespace TanukiP62.HeavyShapeCover
open BooleanField ThirteenSyndrome
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Point := Fin 32

def decodeNat (v : Nat) : Syndrome := fun i => value (Nat.testBit v i.val)
def decode (v : Point) : Syndrome := decodeNat v.val
def encode (x : Syndrome) : Point :=
  ⟨(∑ i : Fin 5,(if BooleanField.encode (x i) then 1 else 0)*2^i.val)%32,Nat.mod_lt _ (by decide)⟩

theorem decode_encode : ∀ x : Syndrome,decode (encode x)=x := by
  unfold decode decodeNat encode BooleanField.encode value
  decide +kernel

theorem encode_decode : ∀ v : Point,encode (decode v)=v := by
  unfold decode decodeNat encode BooleanField.encode value
  decide +kernel

def pointEquiv : Point ≃ Syndrome where
  toFun := decode
  invFun := encode
  left_inv := encode_decode
  right_inv := decode_encode

def xor (v w : Point) : Point := ⟨v.val ^^^ w.val,by
  change v.val ^^^ w.val<2^5
  exact Nat.xor_lt_two_pow v.isLt w.isLt⟩

theorem decodeNat_xor (v w : Nat) : decodeNat (Nat.xor v w)=decodeNat v+decodeNat w := by
  funext i
  change value (Nat.testBit (v ^^^ w) i.val)=_
  rw [Nat.testBit_xor]
  exact xor_is_addition _ _

theorem decode_xor (v w : Point) : decode (xor v w)=decode v+decode w := decodeNat_xor _ _

theorem decodeNat_fold (xs : List Nat) (v : Nat) :
    decodeNat (xs.foldl Nat.xor v)=decodeNat v+(xs.map decodeNat).sum := by
  induction xs generalizing v with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons,ih,decodeNat_xor]
    simp [List.map_cons,List.sum_cons,add_assoc]

def pointSet (w : Nat) : Finset Point := Finset.univ.filter (fun p => Nat.testBit w p.val=true)

@[simp] theorem mem_pointSet (w : Nat) (p : Point) : p ∈ pointSet w ↔ Nat.testBit w p.val=true := by
  simp [pointSet]

def syndromeSet (w : Nat) : Finset Syndrome := (pointSet w).image decode

theorem syndromeSet_card (w : Nat) : (syndromeSet w).card=(pointSet w).card := by
  unfold syndromeSet
  exact Finset.card_image_of_injective _ (show Function.Injective decode from pointEquiv.injective)

theorem decoded_mem (w : Nat) (p : Point) : decode p ∈ syndromeSet w ↔ Nat.testBit w p.val=true := by
  rw [syndromeSet,Finset.mem_image]
  constructor
  · rintro ⟨q,hq,he⟩
    have h : q=p := pointEquiv.injective he
    subst q
    exact (mem_pointSet w p).mp hq
  · intro h
    exact ⟨p,(mem_pointSet w p).mpr h,rfl⟩

#print axioms decode_encode
#print axioms encode_decode
#print axioms decode_xor
#print axioms syndromeSet_card
#print axioms decoded_mem
end
end TanukiP62.HeavyShapeCover
