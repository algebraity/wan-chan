import P_6_2.encoding_semantics.Polynomial

namespace TanukiP62.BooleanField

noncomputable section

def value (b : Bool) : F2 := if b then 1 else 0

theorem xor_is_addition : ∀ a b : Bool,
    value (Bool.xor a b) = value a + value b := by decide

theorem and_is_multiplication : ∀ a b : Bool,
    value (a && b) = value a * value b := by decide

theorem triple_is_product (a b c : Bool) :
    value (a && b && c) = value a * value b * value c := by
  rw [and_is_multiplication, and_is_multiplication]

theorem value_injective : Function.Injective value := by
  intro a b h
  cases a <;> cases b <;> first | rfl | contradiction

theorem fold_is_sum (xs : List Bool) (start : Bool) :
    value (xs.foldl Bool.xor start) = value start + (xs.map value).sum := by
  induction xs generalizing start with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons, ih, xor_is_addition]
    simp [List.map_cons, List.sum_cons, add_assoc]

def encode (x : F2) : Bool := decide (x = 1)

theorem value_encode : ∀ x : F2, value (encode x) = x := by decide +kernel

theorem encode_value : ∀ b : Bool, encode (value b) = b := by decide +kernel

#print axioms value_encode
#print axioms encode_value
#print axioms xor_is_addition
#print axioms and_is_multiplication
#print axioms fold_is_sum

end

end TanukiP62.BooleanField
