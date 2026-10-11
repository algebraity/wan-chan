import C_6_2.pure_crt_factor_constraints.Interface

namespace TanukiC62.PureCRT.MaskTools

open Certificate Interface

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def allowed : List Nat := [5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63]

/-- Every disallowed six-bit form is one of the46 directly certified exclusions. -/
theorem exclusions_complete : ∀ u : Fin 64,
    u.val ∉ allowed → ∃ c : Fin 46, u = excludedMask c := by decide

/-- Integer masks exhaust every actual field-valued coefficient vector. -/
theorem masks_surjective : ∀ u : Vec, ∃ m : Fin 64, maskVector m.val = u := by decide

def chooseMask (u : Vec) : Fin 64 := Classical.choose (masks_surjective u)

theorem chooseMask_correct (u : Vec) : maskVector (chooseMask u).val = u :=
  Classical.choose_spec (masks_surjective u)

#print axioms exclusions_complete
#print axioms masks_surjective

end

end TanukiC62.PureCRT.MaskTools
