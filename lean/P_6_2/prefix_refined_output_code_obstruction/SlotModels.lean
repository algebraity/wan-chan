import P_6_2.prefix_refined_output_code_obstruction.Transport

namespace TanukiP62.OutputCodeObstruction
open BooleanField DistinctOutputProfile ThirteenSyndrome
noncomputable section
set_option maxHeartbeats 0

theorem permutation_symm_weight (e : Equiv.Perm (Fin 13)) (z : Slots) :
    PrefixRefinedCode.naturalWeight ((slotPermutation e).symm z)=PrefixRefinedCode.naturalWeight z := by
  have h := permutation_weight e ((slotPermutation e).symm z)
  rw [LinearEquiv.apply_symm_apply] at h
  exact h.symm

/-- Changing the order of the same thirteen original coordinates carries
the whole labelled model, including every lower bound and the exact kernel. -/
def permuteModel (m : Model) (e : Equiv.Perm (Fin 13)) : Model where
  phi := (slotPermutation e).symm.toLinearMap.comp m.phi
  syndrome := m.syndrome.comp (slotPermutation e).toLinearMap
  phi_injective := (slotPermutation e).symm.injective.comp m.phi_injective
  kernel_range := by
    ext z
    rw [LinearMap.mem_ker,LinearMap.comp_apply,LinearMap.mem_range]
    constructor
    · intro hz
      have hk : slotPermutation e z ∈ m.syndrome.ker := hz
      rw [m.kernel_range,LinearMap.mem_range] at hk
      obtain ⟨q,hq⟩ := hk
      refine ⟨q,?_⟩
      change (slotPermutation e).symm (m.phi q)=z
      rw [hq,LinearEquiv.symm_apply_apply]
    · rintro ⟨q,hq⟩
      have hk : m.phi q ∈ m.syndrome.ker := by
        rw [m.kernel_range,LinearMap.mem_range]
        exact ⟨q,rfl⟩
      rw [LinearMap.mem_ker] at hk
      change (slotPermutation e).symm (m.phi q)=z at hq
      rw [← hq]
      change m.syndrome ((slotPermutation e) ((slotPermutation e).symm (m.phi q)))=0
      rw [LinearEquiv.apply_symm_apply]
      exact hk
  full_lower := by
    intro q hq
    change labelLower q≤
      PrefixRefinedCode.naturalWeight ((slotPermutation e).symm (m.phi (decodeWord q)))
    rw [permutation_symm_weight]
    exact m.full_lower q hq

theorem column_permute (m : Model) (e : Equiv.Perm (Fin 13)) (i : Fin 13) :
    column (permuteModel m e) i=column m (e i) := by
  change m.syndrome (slotPermutation e (slotUnit i))=column m (e i)
  rw [permutation_slot_unit]
  rfl

#print axioms permuteModel
#print axioms column_permute
end
end TanukiP62.OutputCodeObstruction
