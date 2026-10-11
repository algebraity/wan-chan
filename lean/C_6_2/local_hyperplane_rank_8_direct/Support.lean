import C_6_2.local_hyperplane_rank_8_direct.Data

namespace TanukiC62.HyperplaneFiniteSupport
open LocalGeneric LocalB HyperplaneCertificate
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All statements are finite and use kernel reduction, not native_decide.
theorem dot_evaluate : ∀ a h : Fin 8,
    evaluate (mask h.val : V3) (mask a.val) = (HyperplaneProfiles.dot a h : F2) := by
  decide

theorem support_injective : ∀ (p : Fin 7) (a : Fin 8), a ∈ basisUnits p →
    Function.Injective (supportColumn p a) := by decide

theorem support_exact_active : ∀ (p : Fin 7) (a : Fin 8), a ∈ basisUnits p →
    ∀ s : Fin 7,
      evaluate (mask (firstMask p s).val : V3) (mask a.val) = 1 ↔
        ∃ i : Fin 4, supportColumn p a i = s := by decide

theorem basis_unit_parameters : ∀ (p : Fin 7) (a : Fin 8), a ∈ basisUnits p →
    a ≠ 0 ∧ a ≠ 4 := by decide

theorem normalization_injective : ∀ p : Fin 7,
    Function.Injective (normalizedIndex p) := by decide

theorem normalization_exact_active : ∀ (p : Fin 7) (s : Fin 7),
    evaluate (mask (firstMask p s).val : V3) (mask (normalizeUnit p).val) = 1 ↔
      ∃ i : Fin 4, normalizedIndex p i = s := by decide

theorem normalization_unit_parameters : ∀ p : Fin 7,
    normalizeUnit p ≠ 0 ∧ normalizeUnit p ≠ 4 := by decide

theorem normalization_is_basis_unit : ∀ p : Fin 7,
    normalizeUnit p ∈ basisUnits p := by decide

theorem normalizedIndex_eq_support : ∀ (p : Fin 7) (i : Fin 4),
    normalizedIndex p i = supportColumn p (normalizeUnit p) i := by decide

theorem mask4_zero_iff : ∀ x : Fin 16, (mask x.val : V4) = 0 ↔ x = 0 := by decide

#print axioms dot_evaluate
#print axioms support_injective
#print axioms support_exact_active
#print axioms normalization_exact_active
#print axioms mask4_zero_iff

end
end TanukiC62.HyperplaneFiniteSupport
