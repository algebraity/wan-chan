import T_7_2.ordinary_pair_transformations.Flips

namespace TanukiT72.PairTransformations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def xorWord (a b : Fin 128) : Fin 128 :=
  ⟨(a.val ^^^ b.val) % 128, Nat.mod_lt _ (by decide)⟩

theorem xor_word_value : ∀ a b : Fin 128, (xorWord a b).val = a.val ^^^ b.val := by decide

theorem mask_xor_scalar : ∀ (a b : Fin 128) (i : Fin 7),
    Masks.mask (xorWord a b) i = Masks.mask a i + Masks.mask b i := by decide

theorem mask_xor (a b : Fin 128) : Masks.mask (xorWord a b) = Masks.mask a + Masks.mask b :=
  funext (mask_xor_scalar a b)

#print axioms xor_word_value
#print axioms mask_xor
end
end TanukiT72.PairTransformations
