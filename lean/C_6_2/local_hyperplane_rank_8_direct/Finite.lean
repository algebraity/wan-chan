import C_6_2.local_hyperplane_rank_8_direct.PackedCoverage
import C_6_2.local_hyperplane_rank_8_direct.LeftRelations
import C_6_2.local_hyperplane_rank_8_direct.Coefficients
import C_6_2.local_hyperplane_rank_8_direct.Combinations

open scoped BigOperators
namespace TanukiC62.HyperplaneCertificate
open LocalGeneric LocalB HyperplaneEquation
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

/-- The bounded packed checks derive the original field-valued coverage statement. -/
theorem coverage : ∀ (p : Fin 7) (f : Fin 4096), basisValid p f →
    casePattern (caseIndex p f) = p ∧ caseFree (caseIndex p f) = f :=
  PackedCoverage.field_coverage

/-- Rowwise parity is bridged to the actual field left relations. -/
theorem left_relations : ∀ (c : Fin 904) (q : Fin 5) (s : Fin 7),
    (∑ z : Fin 12, relation c q z * stacked (casePattern c) (caseFree c) z s) = 0 :=
  HyperplaneLeftRelations.left_relations

/-- Checked actual-field rows and record membership recover every exact coefficient. -/
theorem coefficients_checked : ∀ (c : Fin 904) (e : Fin 20) (r s : Fin 4),
    coeff c e r s = equationBit c e r s :=
  HyperplaneCoefficients.coefficients_checked

theorem unit_bit_equation : ∀ n : Fin 16, ∀ i : Fin 16,
    maskCoefficient (2^n.val) i.val = if i = n then 1 else 0 := by decide +kernel

theorem mask_nonzero : ∀ x : Fin 16, x ≠ 0 → (mask x.val : V4) ≠ 0 := by decide +kernel

#print axioms coverage
#print axioms left_relations
#print axioms coefficients_checked
#print axioms combinations_checked
#print axioms unit_bit_equation
#print axioms mask_nonzero
end
end TanukiC62.HyperplaneCertificate
