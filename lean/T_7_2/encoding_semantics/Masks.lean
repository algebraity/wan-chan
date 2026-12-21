import T_7_2.encoding_semantics.Quotient

namespace TanukiT72.Masks
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def mask (m : Fin 128) : Vec := fun i => if m.val.testBit i.val then 1 else 0

theorem masks_surjective : ∀ u : Vec, ∃ m : Fin 128, mask m = u := by decide +kernel
theorem mask_injective : Function.Injective mask := by decide +kernel

def chooseMask (u : Vec) : Fin 128 := Classical.choose (masks_surjective u)
theorem chooseMask_correct (u : Vec) : mask (chooseMask u) = u :=
  Classical.choose_spec (masks_surjective u)
theorem chooseMask_mask (m : Fin 128) : chooseMask (mask m) = m :=
  mask_injective (chooseMask_correct (mask m))

theorem mask_zero : mask 0 = 0 := by decide +kernel

#print axioms masks_surjective
#print axioms mask_injective
#print axioms chooseMask_correct
#print axioms chooseMask_mask
end
end TanukiT72.Masks
