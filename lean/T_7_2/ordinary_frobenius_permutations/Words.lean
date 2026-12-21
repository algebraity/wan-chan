import T_7_2.ordinary_frobenius_permutations.Core

open scoped BigOperators
namespace TanukiT72.FrobeniusPermutations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def reverseWord (word : Fin 128) : Fin 128 :=
  ⟨(∑ i : Fin 7, if word.val.testBit i.val then 2 ^ (6-i.val) else 0) % 128,
    Nat.mod_lt _ (by decide)⟩

theorem reverse_word_value : ∀ word : Fin 128, (reverseWord word).val =
    ∑ i : Fin 7, if word.val.testBit i.val then 2 ^ (6-i.val) else 0 := by decide

theorem reverse_mask_scalar : ∀ word : Fin 128, ∀ i : Fin 7,
    Masks.mask (reverseWord word) i = Masks.mask word i.rev := by decide

theorem reverse_mask (word : Fin 128) :
    Masks.mask (reverseWord word) = reversal (Masks.mask word) := by
  funext i
  exact reverse_mask_scalar word i

def sourceWord {r : Nat} (a b c : Fin r → Fin 128) (slot : Fin 3) : Fin r → Fin 128 :=
  match slot.val with
  | 0 => a
  | 1 => b
  | _ => fun s => reverseWord (c s)

def firstWord {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128) : Fin r → Fin 128 :=
  sourceWord a b c (slotIndex n 0)
def secondWord {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128) : Fin r → Fin 128 :=
  sourceWord a b c (slotIndex n 1)
def outputWord {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128) : Fin r → Fin 128 :=
  fun s => reverseWord (sourceWord a b c (slotIndex n 2) s)

theorem source_words_exact {r : Nat} (a b c : Fin r → Fin 128) (slot : Fin 3) :
    (fun s => Masks.mask (sourceWord a b c slot s)) =
      sourceSlot (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
        (fun s => reversal (Masks.mask (c s))) slot := by
  fin_cases slot
  · rfl
  · rfl
  · funext s
    exact reverse_mask (c s)

theorem first_words_exact {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128) :
    (fun s => Masks.mask (firstWord n a b c s)) =
      transformedFirst n (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
        (fun s => Masks.mask (c s)) := source_words_exact a b c (slotIndex n 0)
theorem second_words_exact {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128) :
    (fun s => Masks.mask (secondWord n a b c s)) =
      transformedSecond n (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
        (fun s => Masks.mask (c s)) := source_words_exact a b c (slotIndex n 1)
theorem output_words_exact {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128) :
    (fun s => Masks.mask (outputWord n a b c s)) =
      transformedOutput n (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
        (fun s => Masks.mask (c s)) := by
  funext s
  rw [outputWord, reverse_mask]
  exact congrArg reversal (congrFun (source_words_exact a b c (slotIndex n 2)) s)

theorem word_coefficient_preservation {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128)
    (h : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s))) :
    coefficientExact (fun s => Masks.mask (firstWord n a b c s))
      (fun s => Masks.mask (secondWord n a b c s))
      (fun s => Masks.mask (outputWord n a b c s)) := by
  rw [first_words_exact, second_words_exact, output_words_exact]
  exact actual_coefficient_preservation n _ _ _ h

theorem word_quotient_preservation {r : Nat} (n : Fin 6) (a b c : Fin r → Fin 128)
    (h : coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s))) :
    ∀ x y : Vec,
      reconstructed (fun s => Masks.mask (firstWord n a b c s))
        (fun s => Masks.mask (secondWord n a b c s))
        (fun s => Masks.mask (outputWord n a b c s)) x y =
      coordinates (fromCoordinates x * fromCoordinates y) :=
  (genuine_quotient_iff _ _ _).mpr (word_coefficient_preservation n a b c h)

#print axioms reverse_word_value
#print axioms reverse_mask
#print axioms first_words_exact
#print axioms second_words_exact
#print axioms output_words_exact
#print axioms word_coefficient_preservation
#print axioms word_quotient_preservation
end
end TanukiT72.FrobeniusPermutations
